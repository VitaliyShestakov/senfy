import 'package:senfy/core/app_language.dart';
import 'package:senfy/core/failures.dart';
import 'package:senfy/features/subscription/domain/premium_preview.dart';
import 'package:senfy/features/subscription/domain/subscription.dart';

sealed class SubscriptionEvent {
  const SubscriptionEvent();
}

final class SubscriptionReviewAccessActivated extends SubscriptionEvent {
  const SubscriptionReviewAccessActivated(this.code);

  final String code;
}

final class SubscriptionReviewAccessChecked extends SubscriptionEvent {
  const SubscriptionReviewAccessChecked();
}

final class SubscriptionReviewAccessDisconnected extends SubscriptionEvent {
  const SubscriptionReviewAccessDisconnected();
}

final class SubscriptionPreviewSelected extends SubscriptionEvent {
  const SubscriptionPreviewSelected(this.mode);

  final PremiumPreviewMode mode;
}

class SubscriptionDetailsChanged extends SubscriptionEvent {
  const SubscriptionDetailsChanged(this.details);

  final SubscriptionDetails details;
}

class SubscriptionRefreshRequested extends SubscriptionEvent {
  const SubscriptionRefreshRequested();
}

class SubscriptionOfferingRequested extends SubscriptionEvent {
  const SubscriptionOfferingRequested(this.language);

  final AppLanguage language;
}

class SubscriptionPlanSelected extends SubscriptionEvent {
  const SubscriptionPlanSelected(this.plan);

  final SubscriptionPlan plan;
}

class SubscriptionPurchaseRequested extends SubscriptionEvent {
  const SubscriptionPurchaseRequested();
}

class SubscriptionRestoreRequested extends SubscriptionEvent {
  const SubscriptionRestoreRequested();
}

class SubscriptionUiStarted extends SubscriptionEvent {
  const SubscriptionUiStarted();
}

class SubscriptionUiFinished extends SubscriptionEvent {
  const SubscriptionUiFinished(this.result);

  final SubscriptionActionResult result;
}

class SubscriptionUiFailed extends SubscriptionEvent {
  const SubscriptionUiFailed(this.failure);

  final DomainFailure failure;
}

final class SubscriptionEffectHandled extends SubscriptionEvent {
  const SubscriptionEffectHandled(this.id);

  final int id;
}
