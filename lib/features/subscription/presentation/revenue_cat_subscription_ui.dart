import 'package:flutter/material.dart';
import 'package:purchases_flutter/purchases_flutter.dart';
import 'package:purchases_ui_flutter/purchases_ui_flutter.dart';

import '../../../core/app_language.dart';
import '../../../core/failures.dart';
import '../data/revenue_cat_errors.dart';
import '../data/revenue_cat_subscription_repository.dart';
import '../domain/subscription.dart';
import 'subscription_ui.dart';

class RevenueCatSubscriptionUi implements SubscriptionUi {
  RevenueCatSubscriptionUi(this.repository);

  final RevenueCatSubscriptionRepository repository;
  AppLanguage? _language;

  @override
  Future<void> configureLanguage(AppLanguage language) async {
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
    if (offering == null || offering.identifier != offeringId) {
      return const SizedBox.shrink();
    }
    void handleError(PurchasesError error) {
      final outcome = revenueCatOutcome(error.code);
      if (outcome != null) {
        onFinished(outcome);
      } else {
        onFailure(revenueCatFailure(error));
      }
    }

    return PaywallView(
      key: ValueKey((offering, _language)),
      offering: offering,
      displayCloseButton: false,
      onPurchaseStarted: (_) {
        // The native paywall and SDK serialize their own store operations.
        onStarted();
      },
      onPurchaseCompleted: (info, transaction) {
        repository.acceptCustomerInfo(info);
        onFinished(
          repository.status == .active ? .purchased : .entitlementMissing,
        );
      },
      onPurchaseCancelled: () {
        onFinished(.cancelled);
      },
      onPurchaseError: handleError,
      onRestoreCompleted: (info) {
        repository.acceptCustomerInfo(info);
        onFinished(
          repository.status == .active ? .restored : .nothingToRestore,
        );
      },
      onRestoreError: handleError,
      onDismiss: onDismiss,
    );
  }

  @override
  Future<void> presentCustomerCenter() async {
    repository.beginOperation();
    try {
      await repository.initialize();
      DomainFailure? restoreFailure;
      await RevenueCatUI.presentCustomerCenter(
        onRestoreCompleted: repository.acceptCustomerInfo,
        onRestoreFailed: (error) => restoreFailure = revenueCatFailure(error),
        onPromotionalOfferSucceeded: (info, transaction, offerId) {
          repository.acceptCustomerInfo(info);
        },
      );
      if (restoreFailure != null) {
        throw restoreFailure!;
      }
    } catch (error) {
      throw revenueCatFailure(error);
    } finally {
      repository.endOperation();
    }
  }
}
