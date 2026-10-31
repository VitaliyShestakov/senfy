import 'package:cashify/core/failures.dart';
import 'package:cashify/features/subscription/domain/subscription.dart';
import 'package:flutter/services.dart';
import 'package:purchases_flutter/purchases_flutter.dart';

DomainFailure revenueCatFailure(Object error) {
  if (error is DomainFailure) {
    return error;
  }
  final code = switch (error) {
    PlatformException() => revenueCatErrorCode(error),
    PurchasesError() => error.code,
    _ => PurchasesErrorCode.unknownError,
  };
  return DomainFailure(switch (code) {
    .networkError || .offlineConnectionError => .subscriptionNetwork,
    .configurationError ||
    .invalidCredentialsError => .subscriptionConfiguration,
    .productNotAvailableForPurchaseError ||
    .purchaseInvalidError => .subscriptionUnavailable,
    .purchaseNotAllowedError || .storeProblemError => .subscriptionNotAllowed,
    .operationAlreadyInProgressError => .subscriptionBusy,
    _ => .subscription,
  });
}

PurchasesErrorCode revenueCatErrorCode(PlatformException error) {
  final code = int.tryParse(error.code);
  if (code == null || code < 0 || code >= PurchasesErrorCode.values.length) {
    return .unknownError;
  }
  return PurchasesErrorHelper.getErrorCode(error);
}

SubscriptionActionResult? revenueCatOutcome(PurchasesErrorCode code) =>
    switch (code) {
      .purchaseCancelledError => .cancelled,
      .paymentPendingError => .pending,
      _ => null,
    };
