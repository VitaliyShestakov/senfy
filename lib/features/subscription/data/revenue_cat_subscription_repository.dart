import 'dart:async';
import 'dart:math';

import 'package:flutter/services.dart';
import 'package:purchases_flutter/purchases_flutter.dart'
    hide SubscriptionOption;
import 'package:senfy/core/failures.dart';
import 'package:senfy/features/subscription/data/revenue_cat_configuration.dart';
import 'package:senfy/features/subscription/data/revenue_cat_errors.dart';
import 'package:senfy/features/subscription/domain/review_access.dart';
import 'package:senfy/features/subscription/domain/subscription.dart';

class RevenueCatSubscriptionRepository
    implements SubscriptionRepository, ReviewAccessController {
  RevenueCatSubscriptionRepository(this.configuration, {this.reviewPreferences})
    : _details = SubscriptionDetails(
        status: .unknown,
        environment: configuration.environment,
        reviewAccess:
            configuration.reviewAccessEnabled && reviewPreferences != null
            ? .disconnected
            : .unavailable,
      );

  static const entitlementId = 'senfy_premium';
  static const _knownProducts = <String, SubscriptionPlan>{
    'senfy_weekly_premium': .weekly,
    'Weekly': .weekly,
  };

  final RevenueCatConfiguration configuration;
  final ReviewAccessPreferences? reviewPreferences;
  final _changes = StreamController<SubscriptionDetails>.broadcast(sync: true);
  SubscriptionDetails _details;
  DateTime? _latestCustomerInfoDate;
  Future<void>? _initializing;
  Future<void>? _refreshing;
  Offering? _offering;
  bool _listening = false;
  bool _closed = false;
  bool _switchingIdentity = false;
  int _nativePaywalls = 0;
  int _identityVersion = 0;
  String? _currentUserId;
  String? _previousUserId;
  ReviewAccessActivation _reviewActivation = .pending;
  Future<void> _operations = Future<void>.value();

  int get identityVersion => _identityVersion;

  bool get _reviewConnected => _details.reviewAccess == .connected;

  bool get _usesReviewIdentity =>
      configuration.reviewAccessEnabled &&
      _currentUserId == configuration.reviewAppUserId;

  ReviewAccessSession _reviewSessionFor(PremiumStatus status) =>
      !configuration.reviewAccessEnabled || reviewPreferences == null
      ? .unavailable
      : _usesReviewIdentity &&
            _reviewActivation == .confirmed &&
            status == .active
      ? .connected
      : .disconnected;

  @override
  PremiumStatus get status => _details.status;

  @override
  SubscriptionDetails get details => _details;

  /// SDK objects are used only by this adapter and its RevenueCat UI wrapper.
  Offering? get nativeOffering => _offering;

  @override
  List<SubscriptionPlan> get plans => List<SubscriptionPlan>.unmodifiable(
    _offering?.availablePackages
            .map((package) => _plan(package.packageType))
            .whereType<SubscriptionPlan>() ??
        const <SubscriptionPlan>[],
  );

  Future<T> _serialized<T>(Future<T> Function() action) {
    final result = _operations.then<T>((_) async {
      if (_closed) {
        throw const DomainFailure(.subscriptionUnavailable);
      }
      try {
        await initialize();
        await _recoverPendingActivation();
        return await action();
      } catch (error) {
        throw revenueCatFailure(error);
      }
    });
    _operations = result.then<void>(
      (_) {},
      onError: (Object error, StackTrace stackTrace) {},
    );
    return result;
  }

  void reservePaywall() {
    if (_usesReviewIdentity || _switchingIdentity) {
      throw const DomainFailure(.reviewAccessUnavailable);
    }
    _nativePaywalls++;
  }

  void releasePaywall() {
    if (_nativePaywalls > 0) {
      _nativePaywalls--;
    }
  }

  static SubscriptionPlan? _plan(PackageType type) => switch (type) {
    .annual => .annual,
    .monthly => .monthly,
    .weekly => .weekly,
    _ => null,
  };

  SubscriptionPlan? _planForProduct(String productId) {
    final offering = _offering;
    if (offering != null) {
      for (final package in offering.availablePackages) {
        if (package.storeProduct.identifier == productId) {
          return _plan(package.packageType);
        }
      }
    }
    return _knownProducts[productId];
  }

  @override
  Stream<SubscriptionDetails> watchDetails() =>
      Stream<SubscriptionDetails>.multi((controller) {
        final subscription = _changes.stream.listen(
          controller.add,
          onDone: controller.close,
        );
        controller.add(_details);
        controller.onCancel = subscription.cancel;
      }, isBroadcast: true);

  @override
  Stream<PremiumStatus> watchStatus() =>
      watchDetails().map((details) => details.status).distinct();

  @override
  Future<void> initialize() async {
    if (_closed) {
      throw const DomainFailure(.subscriptionUnavailable);
    }
    final pending = _initializing ??= _configure();
    try {
      await pending;
    } catch (error) {
      if (identical(_initializing, pending)) {
        _initializing = null;
      }
      throw revenueCatFailure(error);
    }
  }

  Future<void> _configure() async {
    configuration.validate();
    await Purchases.setLogLevel(
      configuration.appEnvironment == .dev ? .debug : .error,
    );
    if (!await Purchases.isConfigured) {
      await Purchases.configure(PurchasesConfiguration(configuration.apiKey));
    }
    if (!_closed) {
      if (configuration.reviewAccessEnabled && reviewPreferences != null) {
        _previousUserId = await reviewPreferences!.readPreviousUserId();
        _reviewActivation = await reviewPreferences!.readActivation();
      }
      _setIdentity(await Purchases.appUserID);
      await _recoverPendingActivation();
      Purchases.addCustomerInfoUpdateListener(_onCustomerInfoUpdated);
      _listening = true;
    }
  }

  @override
  Future<void> refresh() async {
    final pending = _refreshing ??= _serialized(_fetchCustomerInfo);
    try {
      await pending;
    } finally {
      if (identical(_refreshing, pending)) {
        _refreshing = null;
      }
    }
  }

  void _onCustomerInfoUpdated(CustomerInfo info) {
    // A delayed SDK notification may belong to the previous identity. Fetch
    // the current identity through the same queue instead of trusting payloads.
    if (!_closed && !_switchingIdentity) {
      unawaited(_refreshFromListener());
    }
  }

  Future<void> _refreshFromListener() async {
    try {
      await refresh();
    } catch (_) {
      // Listener refreshes preserve confirmed access on network failures.
    }
  }

  Future<void> _fetchCustomerInfo() async {
    _setIdentity(await Purchases.appUserID);
    final info = await Purchases.getCustomerInfo();
    if (_usesReviewIdentity && !_hasPremium(info)) {
      await _restorePreviousUser();
      throw const DomainFailure(.reviewAccessNotGranted);
    }
    acceptCustomerInfo(info);
  }

  static bool _hasPremium(CustomerInfo info) =>
      info.entitlements.active[entitlementId]?.isActive == true;

  Future<void> _recoverPendingActivation() async {
    if (!configuration.reviewAccessEnabled || reviewPreferences == null) {
      return;
    }
    if ((_reviewActivation == .pending &&
            (_previousUserId != null || _usesReviewIdentity)) ||
        (_previousUserId != null && !_usesReviewIdentity)) {
      await _restorePreviousUser();
    }
  }

  Future<void> _restorePreviousUser() async {
    final preferences = reviewPreferences!;
    final wasSwitching = _switchingIdentity;
    _switchingIdentity = true;
    _reviewActivation = .pending;
    if (_usesReviewIdentity) {
      _latestCustomerInfoDate = null;
      _details = SubscriptionDetails(
        status: .free,
        environment: configuration.environment,
        reviewAccess: .disconnected,
      );
      if (!_closed) {
        _changes.add(_details);
      }
    }
    try {
      // Persist the uncommitted state before another native identity change.
      // If restoration fails, the next operation/startup must retry it before
      // accepting customer info, purchases or a new activation.
      await preferences.saveActivation(.pending);
      final currentId = await Purchases.appUserID;
      final previousId = _previousUserId;
      final CustomerInfo info;
      if (previousId != null &&
          previousId.isNotEmpty &&
          previousId != configuration.reviewAppUserId) {
        info = currentId == previousId
            ? await Purchases.getCustomerInfo()
            : (await Purchases.logIn(previousId)).customerInfo;
      } else if (currentId == configuration.reviewAppUserId) {
        info = await Purchases.logOut();
      } else {
        info = await Purchases.getCustomerInfo();
      }
      _setIdentity(await Purchases.appUserID);
      acceptCustomerInfo(info);
      await preferences.clearPreviousUserId();
      _previousUserId = null;
    } finally {
      _switchingIdentity = wasSwitching;
    }
  }

  void _setIdentity(String userId) {
    if (_currentUserId == userId) {
      return;
    }
    _currentUserId = userId;
    _identityVersion++;
    _latestCustomerInfoDate = null;
    _offering = null;
    _details = SubscriptionDetails(
      status: .unknown,
      environment: configuration.environment,
      reviewAccess: _reviewSessionFor(.unknown),
    );
    if (!_closed) {
      _changes.add(_details);
    }
  }

  void acceptCustomerInfo(CustomerInfo info, {int? identityVersion}) {
    if (_closed ||
        (_usesReviewIdentity && _reviewActivation != .confirmed) ||
        (identityVersion != null && identityVersion != _identityVersion)) {
      return;
    }
    final requestedAt = DateTime.tryParse(info.requestDate);
    final latest = _latestCustomerInfoDate;
    if (requestedAt != null && latest != null && requestedAt.isBefore(latest)) {
      return;
    }
    _latestCustomerInfoDate = requestedAt ?? latest;
    final entitlement = info.entitlements.all[entitlementId];
    final source = entitlement == null
        ? SubscriptionAccessSource.none
        : entitlement.store == Store.promotional
        ? SubscriptionAccessSource.promotional
        : SubscriptionAccessSource.store;
    final status = entitlement == null
        ? PremiumStatus.free
        : entitlement.isActive
        ? PremiumStatus.active
        : PremiumStatus.expired;
    _details = SubscriptionDetails(
      status: status,
      environment: configuration.environment,
      expiresAt: DateTime.tryParse(entitlement?.expirationDate ?? ''),
      willRenew: source == .store && (entitlement?.willRenew ?? false),
      source: source,
      reviewAccess: _reviewSessionFor(status),
      plan: entitlement == null || source != .store
          ? null
          : _planForProduct(entitlement.productIdentifier),
    );
    _changes.add(_details);
  }

  @override
  Future<SubscriptionOffering> loadOffering() => _serialized(_loadOffering);

  Future<SubscriptionOffering> _loadOffering() async {
    _requireStoreAccess();
    final offering = (await Purchases.getOfferings()).current;
    if (offering == null || offering.availablePackages.isEmpty) {
      throw const DomainFailure(.subscriptionUnavailable);
    }
    final options = <SubscriptionOption>[];
    for (final package in offering.availablePackages) {
      final plan = _plan(package.packageType);
      if (plan != null) {
        options.add(.new(plan: plan, price: package.storeProduct.priceString));
      }
    }
    if (options.isEmpty) {
      throw const DomainFailure(.subscriptionUnavailable);
    }
    _offering = offering;
    return .new(identifier: offering.identifier, options: options);
  }

  @override
  Future<SubscriptionActionResult> purchase(SubscriptionPlan plan) =>
      _serialized(() => _purchase(plan));

  Future<SubscriptionActionResult> _purchase(SubscriptionPlan plan) async {
    _requireStoreAccess();
    if (_nativePaywalls > 0) {
      throw const DomainFailure(.subscriptionBusy);
    }
    try {
      if (_offering == null) {
        await _loadOffering();
      }
      final packages = _offering!.availablePackages.where(
        (package) => _plan(package.packageType) == plan,
      );
      if (packages.isEmpty) {
        throw const DomainFailure(.subscriptionUnavailable);
      }
      final result = await Purchases.purchase(
        PurchaseParams.package(packages.first),
      );
      acceptCustomerInfo(result.customerInfo);
      return status == .active ? .purchased : .entitlementMissing;
    } on PlatformException catch (error) {
      final outcome = revenueCatOutcome(revenueCatErrorCode(error));
      if (outcome != null) {
        return outcome;
      }
      rethrow;
    }
  }

  @override
  Future<SubscriptionActionResult> restore() => _serialized(_restore);

  Future<SubscriptionActionResult> _restore() async {
    _requireStoreAccess();
    if (_nativePaywalls > 0) {
      throw const DomainFailure(.subscriptionBusy);
    }
    try {
      acceptCustomerInfo(await Purchases.restorePurchases());
      return status == .active ? .restored : .nothingToRestore;
    } on PlatformException catch (error) {
      final outcome = revenueCatOutcome(revenueCatErrorCode(error));
      if (outcome != null) {
        return outcome;
      }
      rethrow;
    }
  }

  void _requireStoreAccess() {
    if (_usesReviewIdentity || _switchingIdentity) {
      throw const DomainFailure(.reviewAccessUnavailable);
    }
  }

  void _requireReviewAccess() {
    if (!configuration.reviewAccessEnabled || reviewPreferences == null) {
      throw const DomainFailure(.reviewAccessUnavailable);
    }
    if (_nativePaywalls > 0) {
      throw const DomainFailure(.subscriptionBusy);
    }
  }

  @override
  Future<void> activateReviewAccess(String code) {
    // Validate locally before configuration, requests or identity changes.
    if (!configuration.reviewAccessEnabled || reviewPreferences == null) {
      return Future<void>.error(const DomainFailure(.reviewAccessUnavailable));
    }
    if (code.trim() != configuration.reviewAppUserId) {
      return Future<void>.error(const DomainFailure(.reviewAccessInvalidCode));
    }
    return _serialized(_activateReviewAccess);
  }

  Future<void> _activateReviewAccess() async {
    _requireReviewAccess();
    _switchingIdentity = true;
    try {
      await Purchases.invalidateCustomerInfoCache();
      await _fetchCustomerInfo();
      if (_reviewConnected) {
        return;
      }
      if (status == .active) {
        throw const DomainFailure(.reviewAccessAlreadyPremium);
      }
      _previousUserId = await Purchases.appUserID;
      _reviewActivation = .pending;
      await reviewPreferences!.savePreviousUserId(_previousUserId!);
      // Logging an anonymous customer into a new review identity would alias
      // them permanently. Detach through a unique bridge identity first; the
      // newly generated anonymous customer may be aliased to the demo instead.
      if (await Purchases.isAnonymous) {
        final random = Random.secure();
        final suffix = List<String>.generate(
          16,
          (_) => random.nextInt(256).toRadixString(16).padLeft(2, '0'),
        ).join();
        await Purchases.logIn('senfy-review-bridge-$suffix');
      }
      await Purchases.logOut();
      final result = await Purchases.logIn(configuration.reviewAppUserId);
      final currentId = await Purchases.appUserID;
      if (currentId != configuration.reviewAppUserId ||
          !_hasPremium(result.customerInfo)) {
        throw const DomainFailure(.reviewAccessNotGranted);
      }
      // No connected session or Premium state is published until both the SDK
      // confirms an active entitlement and the commit record has been saved.
      await reviewPreferences!.saveActivation(.confirmed);
      _reviewActivation = .confirmed;
      _setIdentity(currentId);
      acceptCustomerInfo(result.customerInfo);
    } catch (_) {
      if (_previousUserId != null) {
        try {
          await _restorePreviousUser();
        } catch (_) {
          // The pending record survives. Late SDK listeners cannot grant access
          // and every subsequent operation must restore the previous identity.
          _reviewActivation = .pending;
          _setIdentity(await Purchases.appUserID);
        }
      }
      rethrow;
    } finally {
      _switchingIdentity = false;
    }
  }

  @override
  Future<void> checkReviewAccess() => _serialized(() async {
    _requireReviewAccess();
    if (!_reviewConnected) {
      throw const DomainFailure(.reviewAccessUnavailable);
    }
    await Purchases.invalidateCustomerInfoCache();
    await _fetchCustomerInfo();
  });

  @override
  Future<void> disconnectReviewAccess() => _serialized(() async {
    _requireReviewAccess();
    if (!_usesReviewIdentity) {
      return;
    }
    await _restorePreviousUser();
  });

  @override
  Future<void> close() async {
    _closed = true;
    if (_listening) {
      Purchases.removeCustomerInfoUpdateListener(_onCustomerInfoUpdated);
    }
    await _changes.close();
  }
}
