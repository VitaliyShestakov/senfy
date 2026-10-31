import 'package:cashify/features/ledger/domain/ledger.dart';
import 'package:cashify/features/ledger/domain/ledger_repository.dart';
import 'package:cashify/features/onboarding/presentation/bloc/onboarding_event.dart';
import 'package:cashify/features/onboarding/presentation/bloc/onboarding_state.dart';
import 'package:cashify/shared/presentation/effects/presentation_effect.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

export 'package:cashify/features/onboarding/presentation/bloc/onboarding_event.dart';
export 'package:cashify/features/onboarding/presentation/bloc/onboarding_state.dart';

final class OnboardingBloc extends Bloc<OnboardingEvent, OnboardingState> {
  OnboardingBloc({required this._repository, required AppSettings settings})
    : super(
        OnboardingState(
          settings: settings,
          language: settings.language,
          currency: settings.currency,
        ),
      ) {
    on<OnboardingLanguageSelected>(_onOnboardingLanguageSelected);
    on<OnboardingCurrencySelected>(_onOnboardingCurrencySelected);
    on<OnboardingCompleteRequested>(_onOnboardingCompleteRequested);
    on<OnboardingEffectHandled>(_onEffectHandled);
  }

  final LedgerRepository _repository;
  int _nextEffectId = 0;

  void _onOnboardingLanguageSelected(
    OnboardingLanguageSelected event,
    Emitter<OnboardingState> emit,
  ) {
    if (state.busy) {
      return;
    }
    emit(state.copyWith(language: event.language, clearError: true));
  }

  void _onOnboardingCurrencySelected(
    OnboardingCurrencySelected event,
    Emitter<OnboardingState> emit,
  ) {
    if (state.busy) {
      return;
    }
    emit(state.copyWith(currency: event.currency, clearError: true));
  }

  Future<void> _onOnboardingCompleteRequested(
    OnboardingCompleteRequested event,
    Emitter<OnboardingState> emit,
  ) async {
    if (state.busy) {
      return;
    }
    emit(state.copyWith(status: .submitting, clearError: true));
    final draft = state;
    try {
      await _repository.saveSettings(
        draft.settings.copyWith(
          language: draft.language,
          currency: draft.currency,
          onboarded: true,
        ),
      );
      if (!emit.isDone) {
        emit(state.copyWith(status: .success));
      }
    } catch (error) {
      _emitFailure(error, emit, notify: true);
    }
  }

  void _onEffectHandled(
    OnboardingEffectHandled event,
    Emitter<OnboardingState> emit,
  ) {
    if (state.effect?.id != event.id) {
      return;
    }
    emit(state.copyWith(clearEffect: true));
  }

  void _emitFailure(
    Object error,
    Emitter<OnboardingState> emit, {
    bool notify = false,
  }) {
    if (emit.isDone) {
      return;
    }
    final failure = presentationFailure(error);
    emit(
      state.copyWith(
        status: .failure,
        error: failure,
        effect: notify ? FailureEffect(++_nextEffectId, failure) : null,
      ),
    );
  }
}
