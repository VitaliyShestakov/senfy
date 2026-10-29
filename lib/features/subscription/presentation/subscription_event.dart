import '../../../core/app_language.dart';
import '../../../core/failures.dart';
import '../domain/subscription.dart';

sealed class SubscriptionEvent {
  const SubscriptionEvent();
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

class SubscriptionCustomerCenterRequested extends SubscriptionEvent {
  const SubscriptionCustomerCenterRequested(this.language);

  final AppLanguage language;
}

final class SubscriptionEffectHandled extends SubscriptionEvent {
  const SubscriptionEffectHandled(this.id);

  final int id;
}
