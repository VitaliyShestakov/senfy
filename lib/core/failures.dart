enum FailureCode {
  amount,
  precision,
  rate,
  overflow,
  date,
  category,
  categoryName,
  categories,
  entry,
  budget,
  budgetExists,
  budgetChanged,
  settings,
  backup,
  backupVersion,
  conversionRequired,
  staleConversion,
  undo,
  storage,
  subscriptionNetwork,
  subscriptionConfiguration,
  subscriptionUnavailable,
  subscriptionNotAllowed,
  subscriptionUnsupported,
  subscriptionBusy,
  subscription,
  reviewAccessInvalidCode,
  reviewAccessUnavailable,
  reviewAccessAlreadyPremium,
  reviewAccessNotGranted,
}

/// Machine-readable failures. Presentation owns all user-facing messages.
class DomainFailure extends FormatException {
  const DomainFailure(this.code) : super('domain_failure');

  final FailureCode code;
}
