import 'package:senfy/features/subscription/domain/subscription.dart';
import 'package:senfy/shared/presentation/effects/presentation_effect.dart';

final class PaywallRequestedEffect extends PresentationEffect {
  const PaywallRequestedEffect(super.id, this.feature);

  final PremiumFeature feature;
}

final class SubscriptionFeedbackEffect extends PresentationEffect {
  const SubscriptionFeedbackEffect(super.id, this.result);

  final SubscriptionActionResult result;
}

enum ReviewAccessFeedback { granted, disconnected }

final class ReviewAccessFeedbackEffect extends PresentationEffect {
  const ReviewAccessFeedbackEffect(super.id, this.feedback);

  final ReviewAccessFeedback feedback;
}
