import 'dart:async';

import 'package:cashify/core/failures.dart';
import 'package:cashify/features/subscription/data/revenue_cat_configuration.dart';
import 'package:cashify/features/subscription/data/revenue_cat_errors.dart';
import 'package:cashify/features/subscription/domain/subscription.dart';
import 'package:flutter/services.dart';
import 'package:purchases_flutter/purchases_flutter.dart'
    hide SubscriptionOption;

class RevenueCatSubscriptionRepository implements SubscriptionRepository {
  RevenueCatSubscriptionRepository(this.configuration)
    : _details = SubscriptionDetails(
        status: .unknown,
        environment: configuration.environment,
      );

  static const entitlementId = 'create_an_app_called_cashify_premium';
  static const _knownProducts = <String, SubscriptionPlan>{
    'yearly': .annual,
    'monthly': .monthly,
    'weekly': .weekly,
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
  bool _operating = false;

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
    await Purchases.setLogLevel(configuration.debug ? .debug : .error);
    if (!await Purchases.isConfigured) {
      await Purchases.configure(PurchasesConfiguration(configuration.apiKey));
    }
    if (!_closed) {
      Purchases.addCustomerInfoUpdateListener(acceptCustomerInfo);
      _listening = true;
    }
  }

  @override
  Future<void> refresh() async {
    final pending = _refreshing ??= _fetchCustomerInfo();
    try {
      await pending;
    } finally {
      if (identical(_refreshing, pending)) {
        _refreshing = null;
      }
    }
  }

  Future<void> _fetchCustomerInfo() async {
    try {
      await initialize();
      acceptCustomerInfo(await Purchases.getCustomerInfo());
    } catch (error) {
      // Preserve the last SDK-confirmed state when a refresh fails.
      throw revenueCatFailure(error);
    }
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
    _details = SubscriptionDetails(
      status: entitlement == null
          ? .free
          : entitlement.isActive
          ? .active
          : .expired,
      environment: configuration.environment,
      expiresAt: DateTime.tryParse(entitlement?.expirationDate ?? ''),
      willRenew: entitlement?.willRenew ?? false,
      plan: entitlement == null
          ? null
          : _planForProduct(entitlement.productIdentifier),
    );
    _changes.add(_details);
  }

  @override
  Future<SubscriptionOffering> loadOffering() async {
    try {
      await initialize();
      final offering = (await Purchases.getOfferings()).current;
      if (offering == null || offering.availablePackages.isEmpty) {
        throw const DomainFailure(.subscriptionUnavailable);
      }
      final options = <SubscriptionOption>[];
      for (final package in offering.availablePackages) {
        final plan = _plan(package.packageType);
        if (plan != null) {
          options.add(
            .new(plan: plan, price: package.storeProduct.priceString),
          );
        }
      }
      if (options.isEmpty) {
        throw const DomainFailure(.subscriptionUnavailable);
      }
      _offering = offering;
      return .new(identifier: offering.identifier, options: options);
    } catch (error) {
      throw revenueCatFailure(error);
    }
  }

  void beginOperation() {
    if (_operating || _closed) {
      throw const DomainFailure(.subscriptionBusy);
    }
    _operating = true;
  }

  void endOperation() {
    _operating = false;
  }

  @override
  Future<SubscriptionActionResult> purchase(SubscriptionPlan plan) async {
    beginOperation();
    try {
      await initialize();
      if (_offering == null) {
        await loadOffering();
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
      throw revenueCatFailure(error);
    } catch (error) {
      throw revenueCatFailure(error);
    } finally {
      endOperation();
    }
  }

  @override
  Future<SubscriptionActionResult> restore() async {
    beginOperation();
    try {
      await initialize();
      acceptCustomerInfo(await Purchases.restorePurchases());
      return status == .active ? .restored : .nothingToRestore;
    } on PlatformException catch (error) {
      final outcome = revenueCatOutcome(revenueCatErrorCode(error));
      if (outcome != null) {
        return outcome;
      }
      throw revenueCatFailure(error);
    } catch (error) {
      throw revenueCatFailure(error);
    } finally {
      endOperation();
    }
  }

  @override
  Future<void> close() async {
    _closed = true;
    if (_listening) {
      Purchases.removeCustomerInfoUpdateListener(acceptCustomerInfo);
    }
    await _changes.close();
  }
}
