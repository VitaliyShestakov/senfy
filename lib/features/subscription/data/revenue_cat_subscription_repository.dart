import 'dart:async';

import 'package:flutter/services.dart';
import 'package:purchases_flutter/purchases_flutter.dart'
    hide SubscriptionOption;
import 'package:senfy/core/failures.dart';
import 'package:senfy/features/subscription/data/revenue_cat_configuration.dart';
import 'package:senfy/features/subscription/data/revenue_cat_errors.dart';
import 'package:senfy/features/subscription/domain/subscription.dart';

class RevenueCatSubscriptionRepository implements SubscriptionRepository {
  RevenueCatSubscriptionRepository(this.configuration)
    : _details = SubscriptionDetails(
        status: .unknown,
        environment: configuration.environment,
      );

  static const entitlementId = 'senfy_premium';
  static const _knownProducts = <String, SubscriptionPlan>{
    'senfy_weekly_premium': .weekly,
    'senfy_premium:weekly': .weekly,
    'Weekly': .weekly,
  };

  final RevenueCatConfiguration configuration;
  final _changes = StreamController<SubscriptionDetails>.broadcast(sync: true);
  SubscriptionDetails _details;
  DateTime? _latestCustomerInfoDate;
  Future<void>? _initializing;
  Future<void>? _refreshing;
  Offering? _offering;
  bool _listening = false;
  bool _closed = false;
  int _nativePaywalls = 0;
  Future<void> _operations = Future<void>.value();

  bool get hasActivePaywall => _nativePaywalls > 0;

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
    if (_closed) {
      throw const DomainFailure(.subscriptionUnavailable);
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

  SubscriptionPlan? _planForEntitlement(EntitlementInfo entitlement) {
    final basePlanId = entitlement.productPlanIdentifier;
    // Google entitlements expose the subscription and base plan separately,
    // while offering products use the combined subscription:base-plan ID.
    final productId = entitlement.store == .playStore && basePlanId != null
        ? '${entitlement.productIdentifier}:$basePlanId'
        : entitlement.productIdentifier;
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
    // Serialize SDK refreshes with explicit purchase and restore requests.
    if (!_closed) {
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
    acceptCustomerInfo(await Purchases.getCustomerInfo());
  }

  void acceptCustomerInfo(CustomerInfo info) {
    if (_closed) {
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
      plan: entitlement == null || source != .store
          ? null
          : _planForEntitlement(entitlement),
    );
    _changes.add(_details);
  }

  @override
  Future<SubscriptionOffering> loadOffering() => _serialized(_loadOffering);

  Future<SubscriptionOffering> _loadOffering() async {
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

  @override
  Future<void> close() async {
    _closed = true;
    if (_listening) {
      Purchases.removeCustomerInfoUpdateListener(_onCustomerInfoUpdated);
    }
    await _changes.close();
  }
}
