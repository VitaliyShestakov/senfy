import 'package:senfy/core/failures.dart';
import 'package:senfy/features/subscription/domain/subscription.dart';

final class DisabledSubscriptionRepository implements SubscriptionRepository {
  DisabledSubscriptionRepository(BillingEnvironment environment)
    : details = SubscriptionDetails(status: .free, environment: environment);

  @override
  final SubscriptionDetails details;

  @override
  PremiumStatus get status => details.status;

  @override
  List<SubscriptionPlan> get plans => const [];

  @override
  Stream<PremiumStatus> watchStatus() => Stream.value(status);

  @override
  Stream<SubscriptionDetails> watchDetails() => Stream.value(details);

  @override
  Future<void> initialize() async {}

  @override
  Future<void> refresh() async {}

  @override
  Future<SubscriptionOffering> loadOffering() async =>
      throw const DomainFailure(.subscriptionUnavailable);

  @override
  Future<SubscriptionActionResult> purchase(SubscriptionPlan plan) async =>
      throw const DomainFailure(.subscriptionUnavailable);

  @override
  Future<SubscriptionActionResult> restore() async =>
      throw const DomainFailure(.subscriptionUnavailable);

  @override
  Future<void> close() async {}
}
