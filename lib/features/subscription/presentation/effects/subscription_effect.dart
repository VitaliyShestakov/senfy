import 'package:cashify/features/subscription/domain/subscription.dart';
import 'package:cashify/shared/presentation/effects/presentation_effect.dart';

final class PaywallRequestedEffect extends PresentationEffect {
  const PaywallRequestedEffect(super.id, this.feature);

  final PremiumFeature feature;
}

final class SubscriptionFeedbackEffect extends PresentationEffect {
  const SubscriptionFeedbackEffect(super.id, this.result);

  final SubscriptionActionResult result;
}
