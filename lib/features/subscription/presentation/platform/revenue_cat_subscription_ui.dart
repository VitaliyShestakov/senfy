import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:purchases_flutter/purchases_flutter.dart';
import 'package:purchases_ui_flutter/purchases_ui_flutter.dart';
import 'package:senfy/core/app_language.dart';
import 'package:senfy/core/diagnostics/app_logger.dart';
import 'package:senfy/core/failures.dart';
import 'package:senfy/features/subscription/data/revenue_cat_errors.dart';
import 'package:senfy/features/subscription/data/revenue_cat_subscription_repository.dart';
import 'package:senfy/features/subscription/domain/subscription.dart';
import 'package:senfy/features/subscription/presentation/platform/subscription_ui.dart';

class RevenueCatSubscriptionUi implements SubscriptionUi {
  RevenueCatSubscriptionUi(
    this.repository, {
    this.logger = const NoopAppLogger(),
  }) : _readinessObserver = _PaywallReadinessObserver(logger: logger);

  final RevenueCatSubscriptionRepository repository;
  final AppLogger logger;
  final _PaywallReadinessObserver _readinessObserver;
  AppLanguage? _language;

  @override
  Future<void> configureLanguage(AppLanguage language) async {
    try {
      await repository.initialize();
      await Purchases.overridePreferredUILocale(language.code);
      _language = language;
    } catch (error) {
      throw revenueCatFailure(error);
    }
  }

  @override
  Widget paywall({
    required String offeringId,
    required VoidCallback onReady,
    required VoidCallback onStarted,
    required ValueChanged<SubscriptionActionResult> onFinished,
    required ValueChanged<DomainFailure> onFailure,
    required VoidCallback onDismiss,
  }) {
    final offering = repository.nativeOffering;
    if (offering == null || offering.identifier != offeringId) {
      return const SizedBox.shrink();
    }
    void handleError(PurchasesError error) {
      final outcome = revenueCatOutcome(error.code);
      if (outcome != null) {
        onFinished(outcome);
      } else {
        onFailure(revenueCatFailure(error));
      }
    }

    return _PaywallReadinessListener(
      key: ValueKey((offering, _language)),
      offeringId: offeringId,
      onReady: onReady,
      onFailure: onFailure,
      logger: logger,
      observer: _readinessObserver,
      child: PaywallView(
        offering: offering,
        displayCloseButton: false,
        onPurchaseStarted: (_) {
          // The native paywall and SDK serialize their own store operations.
          onStarted();
        },
        onPurchaseCompleted: (info, transaction) {
          repository.acceptCustomerInfo(info);
          onFinished(
            repository.status == .active ? .purchased : .entitlementMissing,
          );
        },
        onPurchaseCancelled: () {
          onFinished(.cancelled);
        },
        onPurchaseError: handleError,
        onRestoreCompleted: (info) {
          repository.acceptCustomerInfo(info);
          onFinished(
            repository.status == .active ? .restored : .nothingToRestore,
          );
        },
        onRestoreError: handleError,
        onDismiss: onDismiss,
      ),
    );
  }
}

class _PaywallReadinessListener extends StatefulWidget {
  const _PaywallReadinessListener({
    super.key,
    required this.offeringId,
    required this.onReady,
    required this.onFailure,
    required this.logger,
    required this.observer,
    required this.child,
  });

  final String offeringId;
  final VoidCallback onReady;
  final ValueChanged<DomainFailure> onFailure;
  final AppLogger logger;
  final _PaywallReadinessObserver observer;
  final Widget child;

  @override
  State<_PaywallReadinessListener> createState() =>
      _PaywallReadinessListenerState();
}

class _PaywallReadinessListenerState extends State<_PaywallReadinessListener> {
  static const _readinessTimeout = Duration(seconds: 20);

  late final Timer _readinessDeadline;
  _PaywallReadinessPhase _phase = .waitingForObserver;

  @override
  void initState() {
    super.initState();
    _readinessDeadline = Timer(_readinessTimeout, _onReadinessTimeout);
    widget.observer.attach(
      owner: this,
      offeringId: widget.offeringId,
      onEvent: _onReadinessEvent,
      onError: _onReadinessError,
      onDone: _onReadinessClosed,
    );
  }

  @override
  void dispose() {
    _readinessDeadline.cancel();
    widget.observer.detach(this);
    super.dispose();
  }

  void _onReadinessEvent(Object? event) {
    if (!mounted || _phase == .ready || _phase == .failed) {
      return;
    }

    // Native false acknowledges that the SDK observer is installed. Only then
    // create the view; native true confirms its paywall impression.
    switch (event) {
      case false:
        if (_phase == .waitingForObserver) {
          setState(() => _phase = .waitingForImpression);
        }
      case true:
        if (_phase != .waitingForImpression) {
          _fail(.unexpectedEvent);
          return;
        }
        _readinessDeadline.cancel();
        setState(() => _phase = .ready);
        widget.onReady();
      default:
        _fail(.unexpectedEvent);
    }
  }

  void _onReadinessError(Object error, StackTrace stackTrace) {
    _fail(.streamError);
  }

  void _onReadinessClosed() {
    _fail(.streamClosed);
  }

  void _onReadinessTimeout() {
    _fail(.timeout);
  }

  void _fail(_PaywallReadinessFailure reason) {
    if (!mounted || _phase == .ready || _phase == .failed) {
      return;
    }

    _readinessDeadline.cancel();
    widget.logger.log(
      .warning,
      'Paywall readiness failed (${reason.name}, ${_phase.name})',
      source: .platform,
    );
    setState(() => _phase = .failed);
    widget.onFailure(const DomainFailure(.subscriptionUnavailable));
  }

  @override
  Widget build(BuildContext context) => switch (_phase) {
    .waitingForObserver ||
    .failed => const Center(child: CircularProgressIndicator()),
    .waitingForImpression || .ready => widget.child,
  };
}

class _PaywallReadinessObserver {
  _PaywallReadinessObserver({required this.logger});

  static const _channel = EventChannel('senfy/paywall_lifecycle');
  static const _cancellationTimeout = Duration(seconds: 5);

  final AppLogger logger;
  StreamSubscription<Object?>? _subscription;
  Future<void> _operations = Future<void>.value();
  Object? _owner;

  void attach({
    required Object owner,
    required String offeringId,
    required ValueChanged<Object?> onEvent,
    required void Function(Object, StackTrace) onError,
    required VoidCallback onDone,
  }) {
    _owner = owner;
    _operations = _operations
        .then<void>((_) async {
          await _cancelSubscription();
          if (!identical(_owner, owner)) {
            return;
          }

          _subscription = _channel
              .receiveBroadcastStream(offeringId)
              .cast<Object?>()
              .listen(
                (event) {
                  if (identical(_owner, owner)) {
                    onEvent(event);
                  }
                },
                onError: (Object error, StackTrace stackTrace) {
                  if (identical(_owner, owner)) {
                    onError(error, stackTrace);
                  }
                },
                onDone: () {
                  if (identical(_owner, owner)) {
                    onDone();
                  }
                },
              );
        })
        .catchError((Object error, StackTrace stackTrace) {
          if (identical(_owner, owner)) {
            onError(error, stackTrace);
          }
        });
  }

  void detach(Object owner) {
    // Flutter may dispose the old widget after the replacement has attached.
    // Only the current owner may cancel this shared platform channel.
    if (!identical(_owner, owner)) {
      return;
    }

    _owner = null;
    _operations = _operations
        .then<void>((_) => _cancelSubscription())
        .catchError((Object error, StackTrace stackTrace) {
          logger.log(
            .warning,
            'Paywall readiness cancellation failed',
            source: .platform,
          );
        });
  }

  Future<void> _cancelSubscription() async {
    final subscription = _subscription;
    _subscription = null;
    await subscription?.cancel().timeout(_cancellationTimeout);
  }
}

enum _PaywallReadinessPhase {
  waitingForObserver,
  waitingForImpression,
  ready,
  failed,
}

enum _PaywallReadinessFailure {
  timeout,
  streamError,
  streamClosed,
  unexpectedEvent,
}
