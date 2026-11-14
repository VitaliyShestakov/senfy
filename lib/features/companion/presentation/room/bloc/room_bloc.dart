import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:senfy/core/calendar.dart';
import 'package:senfy/features/companion/domain/companion.dart';
import 'package:senfy/features/companion/domain/companion_repository.dart';
import 'package:senfy/features/companion/presentation/room/bloc/room_event.dart';
import 'package:senfy/features/companion/presentation/room/bloc/room_state.dart';
import 'package:senfy/features/subscription/domain/subscription.dart';

export 'package:senfy/features/companion/presentation/room/bloc/room_event.dart';
export 'package:senfy/features/companion/presentation/room/bloc/room_state.dart';

class RoomBloc extends Bloc<RoomEvent, RoomState> {
  RoomBloc({
    required this.repository,
    required this.access,
    required this.now,
    required CompanionProgress progress,
  }) : super(RoomState(progress: progress)) {
    on<RoomItemPreviewed>(_onPreviewed);
    on<RoomItemEquipped>(_onEquipped);
    on<RoomProgressObserved>(_onProgressObserved);
    on<RoomSlotCleared>(_onSlotCleared);
    _subscription = repository.watch().listen((value) {
      if (!isClosed) {
        add(RoomProgressObserved(value));
      }
    });
  }

  final CompanionRepository repository;
  final PremiumAccessPolicy access;
  final CompanionClock now;
  late final StreamSubscription<CompanionProgress> _subscription;

  void _onPreviewed(RoomItemPreviewed event, Emitter<RoomState> emit) {
    if (!state.saving) {
      emit(RoomState(progress: state.progress, preview: event.item));
    }
  }

  void _onProgressObserved(
    RoomProgressObserved event,
    Emitter<RoomState> emit,
  ) => emit(
    RoomState(
      progress: event.progress,
      preview: state.preview,
      saving: state.saving,
    ),
  );

  Future<void> _onEquipped(
    RoomItemEquipped event,
    Emitter<RoomState> emit,
  ) async {
    final item = state.preview;
    if (item == null || state.saving) {
      return;
    }
    if (item.premium && access.currentStatus() == .unknown) {
      emit(
        RoomState(
          progress: state.progress,
          preview: item,
          failure: .unavailable,
        ),
      );
      return;
    }
    emit(RoomState(progress: state.progress, preview: item, saving: true));
    try {
      final progress = await repository.update((current) {
        if (item.premium) {
          access.require(.roomDecor);
        } else if (!item.unlocked(current.careMarks)) {
          return current;
        }
        if (current.room[item.slot] == item) {
          return current;
        }
        return current.copyWith(
          room: <RoomSlot, RoomItem>{...current.room, item.slot: item},
          journey: current.journey.copyWith(
            decorationDays: <String>{
              ...current.journey.decorationDays,
              dateKey(now()),
            },
          ),
        );
      });
      if (!emit.isDone) {
        emit(RoomState(progress: progress, preview: item));
      }
    } catch (error) {
      if (!emit.isDone) {
        emit(
          RoomState(
            progress: state.progress,
            preview: item,
            failure: error is PremiumRequired ? .premiumRequired : .storage,
          ),
        );
      }
    }
  }

  Future<void> _onSlotCleared(
    RoomSlotCleared event,
    Emitter<RoomState> emit,
  ) async {
    if (state.saving) {
      return;
    }
    emit(RoomState(progress: state.progress, saving: true));
    try {
      final progress = await repository.update((current) {
        if (!current.room.containsKey(event.slot) ||
            (event.slot == .bed && current.room[event.slot] == .simpleBed)) {
          return current;
        }
        final room = Map<RoomSlot, RoomItem>.of(current.room)
          ..remove(event.slot);
        if (event.slot == .bed) {
          room[.bed] = .simpleBed;
        }
        return current.copyWith(
          room: room,
          journey: current.journey.copyWith(
            decorationDays: <String>{
              ...current.journey.decorationDays,
              dateKey(now()),
            },
          ),
        );
      });
      if (!emit.isDone) {
        emit(RoomState(progress: progress));
      }
    } catch (_) {
      if (!emit.isDone) {
        emit(RoomState(progress: state.progress, failure: .storage));
      }
    }
  }

  @override
  Future<void> close() async {
    await _subscription.cancel();
    await super.close();
  }
}
