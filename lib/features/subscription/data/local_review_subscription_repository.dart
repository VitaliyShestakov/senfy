import 'dart:async';

import 'package:senfy/core/failures.dart';
import 'package:senfy/features/subscription/data/review_access_configuration.dart';
import 'package:senfy/features/subscription/domain/review_access.dart';
import 'package:senfy/features/subscription/domain/subscription.dart';

/// Device-local review access. Code operations never call the store adapter
/// or change its customer identity, purchases, receipts or entitlements.
class LocalReviewSubscriptionRepository
    implements SubscriptionRepository, ReviewAccessController {
  LocalReviewSubscriptionRepository(
    this._repository, {
    required this.configuration,
    required this.preferences,
    required this.hasActivePaywall,
  }) {
    _subscription = _repository.watchDetails().listen((_) => _emitDetails());
  }

  final SubscriptionRepository _repository;
  final ReviewAccessConfiguration configuration;
  final ReviewAccessPreferences preferences;
  final bool Function() hasActivePaywall;
  final _changes = StreamController<SubscriptionDetails>.broadcast(sync: true);
  late final StreamSubscription<SubscriptionDetails> _subscription;
  Future<void>? _loading;
  Future<void> _operations = Future<void>.value();
  bool _loaded = false;
  bool _active = false;
  bool _changingAccess = false;
  bool _closed = false;
  int _storeOperations = 0;

  @override
  PremiumStatus get status => details.status;

  @override
  SubscriptionDetails get details {
    final store = _repository.details;
    if (_active) {
      return .new(
        status: .active,
        environment: store.environment,
        source: .accessCode,
        reviewAccess: .connected,
      );
    }
    return .new(
      status: store.status,
      environment: store.environment,
      expiresAt: store.expiresAt,
      willRenew: store.willRenew,
      plan: store.plan,
      source: store.source,
      reviewAccess: configuration.enabled ? .disconnected : .unavailable,
    );
  }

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

  void _emitDetails() {
    if (!_closed) {
      _changes.add(details);
    }
  }

  Future<void> _loadAccess() async {
    _requireOpen();
    if (_loaded) {
      return;
    }
    final pending = _loading ??= _restoreAccess();
    try {
      await pending;
    } finally {
      if (identical(_loading, pending)) {
        _loading = null;
      }
    }
  }

  Future<void> _restoreAccess() async {
    try {
      await _readAccess();
    } catch (_) {
      // Optional local access storage must not prevent normal store billing.
      _loaded = true;
    }
  }

  Future<void> _readAccess() async {
    final saved = await preferences.readCode();
    _active = saved != null && configuration.accepts(saved);
    _loaded = true;
    _emitDetails();
  }

  void _requireOpen() {
    if (_closed) {
      throw const DomainFailure(.subscriptionUnavailable);
    }
  }

  Future<void> _localOperation(Future<void> Function() action) {
    final result = _operations.then<void>((_) async {
      await _loadAccess();
      _requireOpen();
      if (!configuration.enabled) {
        throw const DomainFailure(.reviewAccessUnavailable);
      }
      if (_storeOperations > 0 || hasActivePaywall()) {
        throw const DomainFailure(.subscriptionBusy);
      }
      _changingAccess = true;
      try {
        await action();
      } finally {
        _changingAccess = false;
      }
    });
    _operations = result.then<void>(
      (_) {},
      onError: (Object error, StackTrace stackTrace) {},
    );
    return result;
  }

  Future<T> _storeOperation<T>(Future<T> Function() action) async {
    await _loadAccess();
    _requireOpen();
    if (_active || _changingAccess) {
      throw const DomainFailure(.reviewAccessUnavailable);
    }
    _storeOperations++;
    try {
      return await action();
    } finally {
      _storeOperations--;
    }
  }

  @override
  Future<void> initialize() async {
    await _loadAccess();
    if (!_active) {
      await _repository.initialize();
    }
  }

  @override
  Future<void> refresh() async {
    await _loadAccess();
    if (_active) {
      _emitDetails();
      return;
    }
    // Background store requests must not delay or revoke a local activation.
    await _repository.refresh();
  }

  @override
  Future<SubscriptionOffering> loadOffering() =>
      _storeOperation(_repository.loadOffering);

  @override
  Future<SubscriptionActionResult> purchase(SubscriptionPlan plan) =>
      _storeOperation(() => _repository.purchase(plan));

  @override
  Future<SubscriptionActionResult> restore() =>
      _storeOperation(_repository.restore);

  @override
  Future<void> activateReviewAccess(String code) {
    if (!configuration.enabled) {
      return Future<void>.error(const DomainFailure(.reviewAccessUnavailable));
    }
    if (!configuration.accepts(code)) {
      return Future<void>.error(const DomainFailure(.reviewAccessInvalidCode));
    }
    return _localOperation(() async {
      if (_active) {
        return;
      }
      if (_repository.status == .active) {
        throw const DomainFailure(.reviewAccessAlreadyPremium);
      }
      // Publish Premium only after the device has persisted this build's code.
      await preferences.saveCode(configuration.code);
      _active = true;
      _emitDetails();
    });
  }

  @override
  Future<void> checkReviewAccess() => _localOperation(() async {
    await _readAccess();
    if (!_active) {
      throw const DomainFailure(.reviewAccessNotGranted);
    }
  });

  @override
  Future<void> disconnectReviewAccess() => _localOperation(() async {
    await preferences.clearCode();
    _active = false;
    _emitDetails();
  });

  @override
  Future<void> close() async {
    _closed = true;
    await _subscription.cancel();
    await _operations;
    await _changes.close();
    await _repository.close();
  }
}
