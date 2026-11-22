import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:senfy/app/app_event.dart';
import 'package:senfy/app/app_state.dart';
import 'package:senfy/core/platform/launch_preferences.dart';
import 'package:senfy/features/ledger/domain/ledger.dart';
import 'package:senfy/features/ledger/domain/ledger_repository.dart';
import 'package:senfy/features/subscription/domain/subscription.dart';
import 'package:senfy/shared/presentation/effects/presentation_effect.dart';

export 'package:senfy/app/app_event.dart';
export 'package:senfy/app/app_state.dart';

final class AppBloc extends Bloc<AppEvent, AppState> {
  AppBloc({
    required this.ledgerRepository,
    required this.subscriptions,
    required this.launchPreferences,
    required this.initialLanguage,
    this.subscriptionMode = .enabled,
  }) : super(const AppState()) {
    on<AppStarted>(_onStarted);
    on<AppLedgerChanged>(_onLedgerChanged);
    on<AppLoadFailed>(_onLoadFailed);
    on<AppPaywallPresented>(_onPaywallPresented);
    on<AppPaywallDismissed>(_onPaywallDismissed);
    on<AppSubscriptionChanged>(_onSubscriptionChanged);
    on<AppStartupSubscriptionUnavailable>(_onStartupSubscriptionUnavailable);

    if (subscriptionMode == .enabled) {
      _statusStream = subscriptions.watchStatus().listen(_subscriptionChanged);
    }
  }

  static const _preferencesTimeout = Duration(seconds: 3);
  static const _subscriptionTimeout = Duration(seconds: 10);

  final LedgerRepository ledgerRepository;
  final SubscriptionRepository subscriptions;
  final LaunchPreferences launchPreferences;
  final AppLanguage initialLanguage;
  final SubscriptionMode subscriptionMode;
  bool _starting = false;
  bool _paywallSeen = false;
  StreamSubscription<Ledger>? _ledgerStream;
  StreamSubscription<PremiumStatus>? _statusStream;

  Future<void> _onStarted(AppStarted event, Emitter<AppState> emit) async {
    if (_starting) {
      return;
    }
    _starting = true;
    emit(AppState(ledger: state.ledger, startupPaywall: state.startupPaywall));
    if (subscriptionMode == .enabled) {
      unawaited(_refreshStartupSubscription());
    }

    try {
      await _ledgerStream?.cancel();
      if (subscriptionMode == .enabled) {
        // Optional preferences must not block the financial database.
        _paywallSeen = await launchPreferences
            .wasPaywallShown()
            .timeout(_preferencesTimeout)
            .catchError((_) => true);
      }
      await ledgerRepository.initialize(initialLanguage);
      if (emit.isDone) {
        return;
      }

      _ledgerStream = ledgerRepository
          .watch(initialLanguage)
          .listen(_ledgerChanged, onError: _loadFailed);
    } catch (error) {
      if (!emit.isDone) {
        emit(
          state.copyWith(phase: .failure, error: presentationFailure(error)),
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

  Future<void> _refreshStartupSubscription() async {
    if (subscriptions.status != .unknown) {
      return;
    }
    try {
      // The repository shares an in-flight refresh with SubscriptionBloc.
      await subscriptions.refresh().timeout(_subscriptionTimeout);
    } catch (_) {
      // A failed status check must not hold back local data or the tour.
    }
    if (!isClosed && subscriptions.status == .unknown) {
      add(const AppStartupSubscriptionUnavailable());
    }
  }

  AppState _resolveStartupPaywall(AppState current, PremiumStatus status) {
    if (subscriptionMode == .disabled ||
        _paywallSeen ||
        current.startupPaywall == .completed) {
      return current.copyWith(phase: .home, startupPaywall: .completed);
    }
    return switch (status) {
      .unknown => current.copyWith(phase: .home),
      .active => current.copyWith(phase: .home, startupPaywall: .completed),
      .free || .expired => current.copyWith(
        phase: .startupPaywall,
        startupPaywall: .showing,
      ),
    };
  }

  void _onLedgerChanged(AppLedgerChanged event, Emitter<AppState> emit) {
    final current = state.copyWith(ledger: event.ledger, clearError: true);
    if (!event.ledger.settings.onboarded) {
      emit(current.copyWith(phase: .onboarding));
      return;
    }
    if (state.phase == .loading ||
        state.phase == .onboarding ||
        state.phase == .failure) {
      emit(_resolveStartupPaywall(current, subscriptions.status));
      return;
    }
    emit(current);
  }

  void _onLoadFailed(AppLoadFailed event, Emitter<AppState> emit) {
    emit(
      state.copyWith(phase: .failure, error: presentationFailure(event.error)),
    );
  }

  Future<void> _onPaywallPresented(
    AppPaywallPresented event,
    Emitter<AppState> emit,
  ) async {
    if (subscriptionMode == .disabled) {
      return;
    }
    _paywallSeen = true;
    try {
      await launchPreferences.markPaywallShown();
    } catch (_) {
      /* Financial data remains accessible if this preference fails. */
    }
  }

  void _onPaywallDismissed(AppPaywallDismissed event, Emitter<AppState> emit) {
    if (state.phase == .startupPaywall) {
      emit(state.copyWith(phase: .home, startupPaywall: .completed));
    }
  }

  void _onSubscriptionChanged(
    AppSubscriptionChanged event,
    Emitter<AppState> emit,
  ) {
    if (event.status == .active && state.phase == .startupPaywall) {
      emit(state.copyWith(phase: .home, startupPaywall: .completed));
    } else if (state.phase == .home && state.startupPaywall == .pending) {
      emit(_resolveStartupPaywall(state, event.status));
    }
  }

  void _onStartupSubscriptionUnavailable(
    AppStartupSubscriptionUnavailable event,
    Emitter<AppState> emit,
  ) {
    if (state.startupPaywall == .pending && subscriptions.status == .unknown) {
      emit(state.copyWith(startupPaywall: .completed));
    }
  }

  @override
  Future<void> close() async {
    await _ledgerStream?.cancel();
    await _statusStream?.cancel();
    await super.close();
  }
}
