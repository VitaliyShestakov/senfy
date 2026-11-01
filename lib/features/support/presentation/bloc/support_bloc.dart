import 'dart:async';

import 'package:cashify/features/support/domain/support_repository.dart';
import 'package:cashify/features/support/presentation/bloc/support_event.dart';
import 'package:cashify/features/support/presentation/bloc/support_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SupportBloc extends Bloc<SupportEvent, SupportState> {
  SupportBloc(this.repository) : super(const SupportState()) {
    on<SupportOpened>(_opened);
    on<SupportEmailChanged>(_emailChanged);
    on<SupportMessageChanged>(_messageChanged);
    on<SupportSendRequested>(_sendRequested);
    on<SupportCooldownElapsed>(_cooldownElapsed);
    add(const SupportOpened());
  }

  final SupportRepository repository;
  Timer? _cooldownTimer;
  bool _checkingAvailability = false;

  Future<void> _opened(SupportOpened event, Emitter<SupportState> emit) async {
    if (_checkingAvailability || state.status != .editing) {
      return;
    }
    _checkingAvailability = true;
    emit(
      state.copyWith(
        availability: state.availability == .unavailable
            ? .retrying
            : .checking,
      ),
    );

    try {
      final next = await repository.nextAllowedSendAt();
      if (!emit.isDone) {
        final active = next != null && next.isAfter(DateTime.now())
            ? next
            : null;
        emit(
          state.copyWith(
            availability: .ready,
            nextAllowedAt: active,
            clearCooldown: active == null,
          ),
        );
        _scheduleCooldown(active);
      }
    } catch (_) {
      if (!emit.isDone) {
        emit(state.copyWith(availability: .unavailable));
      }
    } finally {
      _checkingAvailability = false;
    }
  }

  void _emailChanged(SupportEmailChanged event, Emitter<SupportState> emit) {
    if (state.status == .editing) {
      emit(state.copyWith(email: event.email));
    }
  }

  void _messageChanged(
    SupportMessageChanged event,
    Emitter<SupportState> emit,
  ) {
    if (state.status == .editing) {
      emit(state.copyWith(message: event.message));
    }
  }

  Future<void> _sendRequested(
    SupportSendRequested event,
    Emitter<SupportState> emit,
  ) async {
    if (!state.canSend) {
      return;
    }
    if (!SupportReplyEmail.isValid(state.email)) {
      emit(state.copyWith(failure: .invalidEmail));
      return;
    }
    emit(state.copyWith(status: .sending));
    try {
      await repository.sendMessage(email: state.email, message: state.message);
      if (!emit.isDone) {
        emit(state.copyWith(status: .accepted));
      }
    } on SupportException catch (error) {
      if (!emit.isDone) {
        final next = error.failure == .rateLimited
            ? error.nextAllowedAt ??
                  DateTime.now().add(SupportRepository.minimumInterval)
            : null;
        emit(
          state.copyWith(
            status: .editing,
            failure: error.failure,
            nextAllowedAt: next,
          ),
        );
        _scheduleCooldown(next);
      }
    } catch (_) {
      if (!emit.isDone) {
        emit(state.copyWith(status: .editing, failure: .unavailable));
      }
    }
  }

  void _scheduleCooldown(DateTime? next) {
    _cooldownTimer?.cancel();
    if (next == null) {
      return;
    }
    _cooldownTimer = Timer(next.difference(DateTime.now()), () {
      if (!isClosed) {
        add(const SupportCooldownElapsed());
      }
    });
  }

  void _cooldownElapsed(
    SupportCooldownElapsed event,
    Emitter<SupportState> emit,
  ) {
    emit(state.copyWith(clearCooldown: true));
  }

  @override
  Future<void> close() {
    _cooldownTimer?.cancel();
    return super.close();
  }
}
