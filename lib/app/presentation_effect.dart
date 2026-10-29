import '../features/ledger/domain/ledger.dart';
import '../features/subscription/domain/subscription.dart';
import '../shared/ui_notice.dart';

sealed class PresentationEffect {
  const PresentationEffect(this.id);

  final int id;
}

final class PaywallRequestedEffect extends PresentationEffect {
  const PaywallRequestedEffect(
    super.id,
    this.feature,
  );

  final PremiumFeature feature;
}

final class NoticeEffect extends PresentationEffect {
  const NoticeEffect(
    super.id,
    this.notice,
  );

  final UiNotice notice;
}

final class FailureEffect extends PresentationEffect {
  const FailureEffect(
    super.id,
    this.failure,
  );

  final DomainFailure failure;
}

final class CloseFormEffect extends PresentationEffect {
  const CloseFormEffect(super.id);
}

final class EntryDeletedEffect extends PresentationEffect {
  const EntryDeletedEffect(
    super.id,
    this.entry,
    this.currency,
  );

  final Transaction entry;
  final Currency currency;
}

final class BudgetEditorRequestedEffect extends PresentationEffect {
  const BudgetEditorRequestedEffect(
    super.id,
    this.month,
    this.budget,
  );

  final DateTime month;
  final CategoryBudget? budget;
}

final class RestoreConfirmationEffect extends PresentationEffect {
  const RestoreConfirmationEffect(
    super.id,
    this.candidate,
  );

  final Ledger candidate;
}

final class ConversionConfirmationEffect extends PresentationEffect {
  const ConversionConfirmationEffect(super.id);
}

DomainFailure presentationFailure(Object error) =>
    error is DomainFailure ? error : const DomainFailure(.storage);

final class SubscriptionFeedbackEffect extends PresentationEffect {
  const SubscriptionFeedbackEffect(
    super.id,
    this.result,
  );

  final SubscriptionActionResult result;
}
