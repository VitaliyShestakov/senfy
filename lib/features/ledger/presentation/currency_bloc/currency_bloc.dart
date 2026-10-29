import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../app/presentation_effect.dart';
import '../../domain/ledger.dart';
import '../../domain/ledger_repository.dart';
import '../../domain/use_cases.dart';
import 'currency_event.dart';
import 'currency_state.dart';

export 'currency_event.dart';
export 'currency_state.dart';

final class CurrencyBloc extends Bloc<CurrencyEvent, CurrencyState> {
  CurrencyBloc({
    required this._repository,
    required this._convert,
    required Ledger ledger,
  }) : super(
         CurrencyState(
           ledger: ledger,
           target: ledger.settings.currency,
         ),
       ) {
    on<CurrencyTargetSelected>(_onCurrencyTargetSelected);
    on<CurrencyRateChanged>(_onCurrencyRateChanged);
    on<CurrencyLedgerUpdated>(_onCurrencyLedgerUpdated);
    on<CurrencyPreviewRequested>(_onCurrencyPreviewRequested);
    on<CurrencyConversionRequested>(_onCurrencyConversionRequested);
    on<CurrencyConversionConfirmed>(_onCurrencyConversionConfirmed);
    on<CurrencyEffectHandled>(_onEffectHandled);
  }

  final LedgerRepository _repository;
  final ConvertCurrency _convert;
  int _nextEffectId = 0;

  void _onCurrencyTargetSelected(
    CurrencyTargetSelected event,
    Emitter<CurrencyState> emit,
  ) {
    if (state.busy) {
      return;
    }
    emit(
      state.copyWith(
        target: event.target,
        clearPreview: true,
        clearError: true,
        status: .idle,
      ),
    );
  }

  void _onCurrencyRateChanged(
    CurrencyRateChanged event,
    Emitter<CurrencyState> emit,
  ) {
    if (state.busy) {
      return;
    }
    emit(
      state.copyWith(
        rate: event.rate,
        clearPreview: true,
        clearError: true,
        status: .idle,
      ),
    );
  }

  void _onCurrencyLedgerUpdated(
    CurrencyLedgerUpdated event,
    Emitter<CurrencyState> emit,
  ) {
    emit(
      state.copyWith(
        ledger: event.ledger,
        clearPreview: !state.busy,
      ),
    );
  }

  Future<void> _onCurrencyPreviewRequested(
    CurrencyPreviewRequested event,
    Emitter<CurrencyState> emit,
  ) async {
    if (state.busy || state.target == state.ledger.settings.currency) {
      return;
    }
    emit(
      state.copyWith(
        status: .submitting,
        clearError: true,
      ),
    );
    final draft = state;
    try {
      if (!draft.hasData) {
        await _repository.saveSettings(
          draft.ledger.settings.copyWith(currency: draft.target),
        );
        if (!emit.isDone) {
          emit(
            state.copyWith(
              status: .success,
              effect: CloseFormEffect(++_nextEffectId),
            ),
          );
        }
      } else {
        final preview = await _convert.preview(
          draft.target,
          draft.rate,
        );
        if (!emit.isDone) {
          emit(
            state.copyWith(
              status: .idle,
              preview: preview,
            ),
          );
        }
      }
    } catch (error) {
      _emitFailure(
        error,
        emit,
      );
    }
  }

  void _onCurrencyConversionRequested(
    CurrencyConversionRequested event,
    Emitter<CurrencyState> emit,
  ) {
    if (state.busy || state.preview == null || state.effect != null) {
      return;
    }
    emit(state.copyWith(effect: ConversionConfirmationEffect(++_nextEffectId)));
  }

  Future<void> _onCurrencyConversionConfirmed(
    CurrencyConversionConfirmed event,
    Emitter<CurrencyState> emit,
  ) async {
    if (state.busy || state.preview == null) {
      return;
    }
    final preview = state.preview!;
    emit(
      state.copyWith(
        status: .submitting,
        clearError: true,
      ),
    );
    try {
      final converted = await _convert(preview);
      if (emit.isDone) {
        return;
      }
      emit(
        state.copyWith(
          status: converted ? .success : .idle,
          effect: converted
              ? CloseFormEffect(++_nextEffectId)
              : NoticeEffect(
                  ++_nextEffectId,
                  .conversionCancelled,
                ),
        ),
      );
    } catch (error) {
      _emitFailure(
        error,
        emit,
      );
    }
  }

  void _onEffectHandled(
    CurrencyEffectHandled event,
    Emitter<CurrencyState> emit,
  ) {
    if (state.effect?.id != event.id) {
      return;
    }
    emit(state.copyWith(clearEffect: true));
  }

  void _emitFailure(
    Object error,
    Emitter<CurrencyState> emit, {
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
        effect: notify
            ? FailureEffect(
                ++_nextEffectId,
                failure,
              )
            : null,
      ),
    );
  }
}
