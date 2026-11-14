import 'package:material_ui/material_ui.dart';
import 'package:purchases_flutter/purchases_flutter.dart';
import 'package:purchases_ui_flutter/purchases_ui_flutter.dart';
import 'package:senfy/core/app_language.dart';
import 'package:senfy/core/failures.dart';
import 'package:senfy/features/subscription/data/revenue_cat_errors.dart';
import 'package:senfy/features/subscription/data/revenue_cat_subscription_repository.dart';
import 'package:senfy/features/subscription/domain/subscription.dart';
import 'package:senfy/features/subscription/presentation/platform/subscription_ui.dart';

class RevenueCatSubscriptionUi implements SubscriptionUi {
  RevenueCatSubscriptionUi(this.repository, {required this.access});

  final RevenueCatSubscriptionRepository repository;
  final SubscriptionRepository access;
  AppLanguage? _language;

  @override
  Future<void> configureLanguage(AppLanguage language) async {
    if (access.details.reviewAccess == .connected) {
      throw const DomainFailure(.reviewAccessUnavailable);
    }
    try {
      await repository.initialize();
      await Purchases.overridePreferredUILocale(language.code);
      _language = language;
    } catch (error) {
      throw revenueCatFailure(error);
    }
  }

  @override
  Widget paywall({
    required String offeringId,
    required VoidCallback onStarted,
    required ValueChanged<SubscriptionActionResult> onFinished,
    required ValueChanged<DomainFailure> onFailure,
    required VoidCallback onDismiss,
  }) {
    final offering = repository.nativeOffering;
    if (offering == null ||
        offering.identifier != offeringId ||
        access.details.reviewAccess == .connected) {
      return const SizedBox.shrink();
    }
    bool isCurrent() => access.details.reviewAccess != .connected;

    void finish(SubscriptionActionResult result) {
      if (isCurrent()) {
        onFinished(result);
      }
    }

    void complete(
      CustomerInfo info,
      SubscriptionActionResult success,
      SubscriptionActionResult missing,
    ) {
      if (!isCurrent()) {
        return;
      }
      repository.acceptCustomerInfo(info);
      finish(repository.status == .active ? success : missing);
    }

    void handleError(PurchasesError error) {
      if (!isCurrent()) {
        return;
      }
      final outcome = revenueCatOutcome(error.code);
      if (outcome != null) {
        finish(outcome);
      } else {
        onFailure(revenueCatFailure(error));
      }
    }

    return _StorePaywallSession(
      repository: repository,
      child: PaywallView(
        key: ValueKey((offering, _language)),
        offering: offering,
        displayCloseButton: false,
        onPurchaseStarted: (_) {
          if (isCurrent()) {
            onStarted();
          }
        },
        onPurchaseCompleted: (info, transaction) =>
            complete(info, .purchased, .entitlementMissing),
        onPurchaseCancelled: () => finish(.cancelled),
        onPurchaseError: handleError,
        onRestoreCompleted: (info) =>
            complete(info, .restored, .nothingToRestore),
        onRestoreError: handleError,
        onDismiss: () {
          if (isCurrent()) {
            onDismiss();
          }
        },
      ),
    );
  }
}

/// Keep local access activation out of the native purchase/restore UI session.
class _StorePaywallSession extends StatefulWidget {
  const _StorePaywallSession({required this.repository, required this.child});

  final RevenueCatSubscriptionRepository repository;
  final Widget child;

  @override
  State<_StorePaywallSession> createState() => _StorePaywallSessionState();
}

class _StorePaywallSessionState extends State<_StorePaywallSession> {
  @override
  void initState() {
    super.initState();
    widget.repository.reservePaywall();
  }

  @override
  void dispose() {
    widget.repository.releasePaywall();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
