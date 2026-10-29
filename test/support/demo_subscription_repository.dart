import 'dart:async';

import 'package:cashify/features/subscription/domain/subscription.dart';

class DemoSubscriptionRepository implements SubscriptionRepository {
  DemoSubscriptionRepository({PremiumStatus initialStatus = .free})
    : _status = initialStatus;

  final PremiumStatus _status;
  final _changes = StreamController<PremiumStatus>.broadcast(sync: true);

  @override
  PremiumStatus get status => _status;

  @override
  SubscriptionDetails get details =>
      .new(status: status, environment: .testStore);

  @override
  Stream<SubscriptionDetails> watchDetails() =>
      watchStatus().map((status) => details);

  @override
  Future<void> initialize() async {}

  @override
  Future<void> refresh() async {}

  @override
  Future<SubscriptionOffering> loadOffering() async =>
      .new(identifier: 'fixture', options: const <SubscriptionOption>[]);

  @override
  List<SubscriptionPlan> get plans => const [.monthly, .annual, .weekly];

  @override
  Stream<PremiumStatus> watchStatus() => Stream.multi((controller) {
    final subscription = _changes.stream.listen(
      controller.add,
      onError: controller.addError,
    );
    controller.add(_status);
    controller.onCancel = subscription.cancel;
  }, isBroadcast: true);

  @override
  Future<SubscriptionActionResult> purchase(SubscriptionPlan plan) async =>
      .cancelled;

  @override
  Future<SubscriptionActionResult> restore() async => .nothingToRestore;

  @override
  Future<void> close() => _changes.close();
}
