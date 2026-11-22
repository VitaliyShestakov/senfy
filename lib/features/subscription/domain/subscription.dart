import 'package:senfy/features/ledger/domain/ledger.dart';

enum PremiumStatus { unknown, free, active, expired }

enum SubscriptionMode {
  disabled,
  enabled;

  bool allowsFullAccess(PremiumStatus status) =>
      this == .disabled || status == .active;
}

enum PremiumFeature { categories, comparisons, budgets }

enum SubscriptionActionResult {
  purchased,
  restored,
  nothingToRestore,
  cancelled,
  pending,
  entitlementMissing,
}

enum SubscriptionPlan { weekly, monthly, annual }

enum BillingEnvironment { testStore, store }

enum SubscriptionAccessSource { none, store, promotional, preview, accessCode }

enum ReviewAccessSession { unavailable, disconnected, connected }

class SubscriptionDetails {
  const SubscriptionDetails({
    required this.status,
    required this.environment,
    this.expiresAt,
    this.willRenew = false,
    this.plan,
    this.source = .none,
    this.reviewAccess = .unavailable,
  });

  final PremiumStatus status;
  final BillingEnvironment environment;
  final DateTime? expiresAt;
  final bool willRenew;
  final SubscriptionPlan? plan;
  final SubscriptionAccessSource source;
  final ReviewAccessSession reviewAccess;

  bool get canManageStoreSubscription =>
      status == .active &&
      environment == .store &&
      source == .store &&
      reviewAccess != .connected;
}

class SubscriptionOption {
  const SubscriptionOption({required this.plan, required this.price});

  final SubscriptionPlan plan;
  final String price;
}

class SubscriptionOffering {
  SubscriptionOffering({
    required this.identifier,
    required List<SubscriptionOption> options,
  }) : options = List<SubscriptionOption>.unmodifiable(options);

  final String identifier;
  final List<SubscriptionOption> options;
}

class PremiumRequired implements Exception {
  const PremiumRequired(this.feature);

  final PremiumFeature feature;
}

abstract interface class SubscriptionRepository {
  PremiumStatus get status;

  SubscriptionDetails get details;

  List<SubscriptionPlan> get plans;

  Stream<PremiumStatus> watchStatus();

  Stream<SubscriptionDetails> watchDetails();

  Future<void> initialize();

  Future<void> refresh();

  Future<SubscriptionOffering> loadOffering();

  Future<SubscriptionActionResult> purchase(SubscriptionPlan plan);

  Future<SubscriptionActionResult> restore();

  Future<void> close();
}

class PremiumAccessPolicy {
  PremiumAccessPolicy(this.currentStatus, {this.subscriptionMode = .enabled});

  static const freeCustomCategoryLimit = 3;

  final PremiumStatus Function() currentStatus;
  final SubscriptionMode subscriptionMode;

  bool get hasFullAccess => subscriptionMode.allowsFullAccess(currentStatus());

  void require(PremiumFeature feature) {
    if (!hasFullAccess) {
      throw PremiumRequired(feature);
    }
  }

  void allowCategory(Ledger ledger, Category category) {
    if (category.builtIn || category.archived || hasFullAccess) {
      return;
    }
    final alreadyActive = ledger.categories.any(
      (c) => c.id == category.id && !c.archived,
    );
    if (!alreadyActive &&
        ledger.activeCustomCategoryCount >= freeCustomCategoryLimit) {
      throw const PremiumRequired(.categories);
    }
  }
}
