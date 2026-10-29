import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../core/platform/launch_preferences.dart';
import '../features/ledger/domain/ledger.dart';
import '../features/ledger/domain/ledger_repository.dart';
import '../features/subscription/domain/subscription.dart';
import 'app_event.dart';
import 'app_state.dart';
import 'presentation_effect.dart';

export 'app_event.dart';
export 'app_state.dart';

final class AppBloc extends Bloc<AppEvent, AppState> {
  AppBloc({
    required this.ledgerRepository,
    required this.subscriptions,
    required this.launchPreferences,
    required this.initialLanguage,
  }) : super(const AppState()) {
    on<AppStarted>(_onStarted);
    on<AppLedgerChanged>(_onLedgerChanged);
    on<AppLoadFailed>(_onLoadFailed);
    on<AppPaywallPresented>(_onPaywallPresented);
    on<AppPaywallDismissed>(_onPaywallDismissed);
    on<AppSubscriptionChanged>(_onSubscriptionChanged);

    _statusStream = subscriptions.watchStatus().listen(_subscriptionChanged);
  }

  final LedgerRepository ledgerRepository;
  final SubscriptionRepository subscriptions;
  final LaunchPreferences launchPreferences;
  final AppLanguage initialLanguage;
  bool _starting = false;
  bool _paywallSeen = false;
  bool _startupResolved = false;
  StreamSubscription<Ledger>? _ledgerStream;
  late final StreamSubscription<PremiumStatus> _statusStream;

  Future<void> _onStarted(
    AppStarted event,
    Emitter<AppState> emit,
  ) async {
    if (_starting) {
      return;
    }
    _starting = true;
    emit(AppState(ledger: state.ledger));

    try {
      await _ledgerStream?.cancel();
      // Optional presentation preferences must not block the financial database.
      _paywallSeen = await launchPreferences.wasPaywallShown().catchError(
        (_) => true,
      );
      await ledgerRepository.initialize(initialLanguage);
      if (emit.isDone) {
        return;
      }

      _ledgerStream = ledgerRepository
          .watch(initialLanguage)
          .listen(
            _ledgerChanged,
            onError: _loadFailed,
          );
    } catch (error) {
      if (!emit.isDone) {
        emit(
          state.copyWith(
            phase: .failure,
            error: presentationFailure(error),
          ),
        );
      }
    } finally {
      _starting = false;
    }
  }

  void _ledgerChanged(Ledger ledger) {
    if (!isClosed) {
      add(AppLedgerChanged(ledger));
    }
  }

  void _loadFailed(Object error) {
    if (!isClosed) {
      add(AppLoadFailed(error));
    }
  }

  void _subscriptionChanged(PremiumStatus status) {
    if (!isClosed) {
      add(AppSubscriptionChanged(status));
    }
  }

  void _onLedgerChanged(
    AppLedgerChanged event,
    Emitter<AppState> emit,
  ) {
    var phase = state.phase;
    if (!event.ledger.settings.onboarded) {
      phase = .onboarding;
    } else if (phase == .loading || phase == .onboarding || phase == .failure) {
      final canOffer =
          subscriptions.status != .active && subscriptions.status != .unknown;
      phase = !_startupResolved && !_paywallSeen && canOffer
          ? .startupPaywall
          : .home;
      _startupResolved = true;
    }

    emit(
      AppState(
        phase: phase,
        ledger: event.ledger,
      ),
    );
  }

  void _onLoadFailed(
    AppLoadFailed event,
    Emitter<AppState> emit,
  ) {
    emit(
      state.copyWith(
        phase: .failure,
        error: presentationFailure(event.error),
      ),
    );
  }

  Future<void> _onPaywallPresented(
    AppPaywallPresented event,
    Emitter<AppState> emit,
  ) async {
    _paywallSeen = true;
    try {
      await launchPreferences.markPaywallShown();
    } catch (_) {
      /* Financial data remains accessible if this preference fails. */
    }
  }

  void _onPaywallDismissed(
    AppPaywallDismissed event,
    Emitter<AppState> emit,
  ) {
    if (state.phase == .startupPaywall) {
      emit(state.copyWith(phase: .home));
    }
  }

  void _onSubscriptionChanged(
    AppSubscriptionChanged event,
    Emitter<AppState> emit,
  ) {
    if (event.status == .active && state.phase == .startupPaywall) {
      emit(state.copyWith(phase: .home));
    }
  }

  @override
  Future<void> close() async {
    await _ledgerStream?.cancel();
    await _statusStream.cancel();
    await super.close();
  }
}
