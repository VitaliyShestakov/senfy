import 'dart:async';

import 'package:senfy/features/subscription/domain/premium_preview.dart';
import 'package:senfy/features/subscription/domain/subscription.dart';

/// Session-only UI access override, injected exclusively in the dev environment.
class PreviewSubscriptionRepository
    implements SubscriptionRepository, PremiumPreviewController {
  PreviewSubscriptionRepository(this._repository) {
    _subscription = _repository.watchDetails().listen((_) {
      _changes.add(details);
    });
  }

  final SubscriptionRepository _repository;
  final _changes = StreamController<SubscriptionDetails>.broadcast(sync: true);
  late final StreamSubscription<SubscriptionDetails> _subscription;
  PremiumPreviewMode _mode = .actual;

  @override
  PremiumPreviewMode get mode => _mode;

  @override
  void setMode(PremiumPreviewMode mode) {
    if (_mode == mode) {
      return;
    }
    _mode = mode;
    _changes.add(details);
  }

  @override
  PremiumStatus get status => details.status;

  @override
  SubscriptionDetails get details => switch (_mode) {
    .actual => _repository.details,
    .free || .premium => SubscriptionDetails(
      status: _mode == .premium ? .active : .free,
      environment: _repository.details.environment,
      source: .preview,
    ),
  };

  @override
  List<SubscriptionPlan> get plans => _repository.plans;

  @override
  Stream<SubscriptionDetails> watchDetails() =>
      Stream<SubscriptionDetails>.multi((controller) {
        final subscription = _changes.stream.listen(
          controller.add,
          onDone: controller.close,
        );
        controller.add(details);
        controller.onCancel = subscription.cancel;
      }, isBroadcast: true);

  @override
  Stream<PremiumStatus> watchStatus() =>
      watchDetails().map((details) => details.status).distinct();

  @override
  Future<void> initialize() => _repository.initialize();

  @override
  Future<void> refresh() => _repository.refresh();

  @override
  Future<SubscriptionOffering> loadOffering() => _repository.loadOffering();

  @override
  Future<SubscriptionActionResult> purchase(SubscriptionPlan plan) =>
      _repository.purchase(plan);

  @override
  Future<SubscriptionActionResult> restore() => _repository.restore();

  @override
  Future<void> close() async {
    await _subscription.cancel();
    await _changes.close();
    await _repository.close();
  }
}
