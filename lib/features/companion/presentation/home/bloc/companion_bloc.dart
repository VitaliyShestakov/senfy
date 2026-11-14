import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:senfy/core/amount_input.dart';
import 'package:senfy/features/companion/domain/companion.dart';
import 'package:senfy/features/companion/domain/companion_repository.dart';
import 'package:senfy/features/companion/presentation/home/bloc/companion_event.dart';
import 'package:senfy/features/companion/presentation/home/bloc/companion_state.dart';
import 'package:senfy/features/ledger/domain/ledger.dart';
import 'package:senfy/features/subscription/domain/subscription.dart';

export 'package:senfy/features/companion/presentation/home/bloc/companion_event.dart';
export 'package:senfy/features/companion/presentation/home/bloc/companion_state.dart';

class CompanionBloc extends Bloc<CompanionEvent, CompanionState> {
  CompanionBloc({
    required this.repository,
    required Ledger ledger,
    required PremiumStatus premium,
    required this.now,
  }) : super(CompanionState(ledger: ledger, premium: premium, now: now())) {
    on<CompanionStarted>(_onStarted);
    on<CompanionProgressObserved>(_onProgressObserved);
    on<CompanionLedgerChanged>(_onLedgerChanged);
    on<CompanionPremiumChanged>(_onPremiumChanged);
    on<CompanionCalendarChanged>(_onCalendarChanged);
    on<CompanionPlanSubmitted>(_onPlanSubmitted);
    on<CompanionDayReviewed>(_onDayReviewed);
    on<CompanionWeekReviewed>(_onWeekReviewed);
    on<CompanionCelebrationFinished>(_onCelebrationFinished);
    on<CompanionFailureDismissed>(_onFailureDismissed);
    on<CompanionJourneyRequested>(_onJourneyRequested);
    on<CompanionQuestClaimed>(_onQuestClaimed);
    on<CompanionPetInteracted>(_onPetInteracted);
  }

  final CompanionRepository repository;
  final DateTime Function() now;
  StreamSubscription<CompanionProgress>? _subscription;
  Timer? _celebration;
  bool _syncingJourney = false;
  bool _syncJourneyAgain = false;
  int _rewardId = 0;

  Future<void> _onStarted(
    CompanionStarted event,
    Emitter<CompanionState> emit,
  ) async {
    if (state.saving) {
      return;
    }
    emit(state.copyWith(loading: true, clearError: true));
    _subscription ??= repository.watch().listen((progress) {
      if (!isClosed) {
        add(CompanionProgressObserved(progress));
      }
    });
    try {
      final progress = await repository.read();
      if (!emit.isDone) {
        emit(state.copyWith(progress: progress, loading: false));
        add(CompanionPremiumChanged(state.premium));
        add(const CompanionJourneyRequested());
        if (progress.plan != null &&
            progress.plan!.currency != state.ledger.currency) {
          add(CompanionLedgerChanged(state.ledger));
        }
      }
    } catch (_) {
      if (!emit.isDone) {
        emit(
          state.copyWith(loading: false, error: const DomainFailure(.storage)),
        );
      }
    }
  }

  void _onProgressObserved(
    CompanionProgressObserved event,
    Emitter<CompanionState> emit,
  ) {
    emit(
      state.copyWith(
        progress: event.progress,
        loading: false,
        clearError: true,
      ),
    );
    add(CompanionPremiumChanged(state.premium));
    add(const CompanionJourneyRequested());
    if (event.progress.plan != null &&
        event.progress.plan!.currency != state.ledger.currency) {
      add(CompanionLedgerChanged(state.ledger));
    }
  }

  Future<void> _onLedgerChanged(
    CompanionLedgerChanged event,
    Emitter<CompanionState> emit,
  ) async {
    emit(state.copyWith(ledger: event.ledger, now: now()));
    add(const CompanionJourneyRequested());
    final plan = state.progress?.plan;
    if (plan == null || plan.currency == event.ledger.currency) {
      return;
    }
    try {
      final progress = await repository.update(
        (current) => current.plan?.currency == event.ledger.currency
            ? current
            : current.copyWith(clearPlan: true),
      );
      if (!emit.isDone) {
        emit(state.copyWith(progress: progress));
      }
    } catch (_) {
      if (!emit.isDone) {
        emit(state.copyWith(error: const DomainFailure(.storage)));
      }
    }
  }

  Future<void> _onPremiumChanged(
    CompanionPremiumChanged event,
    Emitter<CompanionState> emit,
  ) async {
    emit(state.copyWith(premium: event.status));
    if ((event.status == .free || event.status == .expired) &&
        (state.progress?.room.values.any((item) => item.premium) ?? false) &&
        !state.saving) {
      await _commit((current) => current.withoutPremiumDecor(), emit);
    }
  }

  void _onCalendarChanged(
    CompanionCalendarChanged event,
    Emitter<CompanionState> emit,
  ) {
    emit(state.copyWith(now: now(), celebrating: false));
    add(const CompanionJourneyRequested());
  }

  Future<void> _onPlanSubmitted(
    CompanionPlanSubmitted event,
    Emitter<CompanionState> emit,
  ) async {
    if (state.saving || state.progress == null) {
      return;
    }
    try {
      if (event.currency != state.ledger.currency) {
        throw const DomainFailure(.staleConversion);
      }
      if (event.month != monthKey(now())) {
        throw const DomainFailure(.date);
      }
      final plan = MonthlySpendingPlan(
        month: monthKey(now()),
        currency: event.currency,
        limit: parseMoney(
          amountInputForValidation(normalizeDecimalInput(event.amount)),
          event.currency,
        ),
      );
      await _commit(
        (current) => current.copyWith(
          plan: plan,
          firstPlanCompleted: true,
          journey: current.journey.copyWith(
            planMonths: <String>{...current.journey.planMonths, plan.month},
          ),
        ),
        emit,
        reward: true,
      );
    } on DomainFailure catch (error) {
      emit(state.copyWith(error: error));
    }
  }

  Future<void> _onDayReviewed(
    CompanionDayReviewed event,
    Emitter<CompanionState> emit,
  ) async {
    final today = dateKey(now());
    if (state.saving || state.progress == null || event.date != today) {
      return;
    }
    final hasEntries = state.ledger.entries.any((entry) => entry.date == today);
    if (hasEntries != (event.choice == .recorded)) {
      return;
    }
    await _commit(
      (current) => current.copyWith(
        completedDays: <String>{...current.completedDays, today},
      ),
      emit,
      reward: true,
    );
  }

  Future<void> _onWeekReviewed(
    CompanionWeekReviewed event,
    Emitter<CompanionState> emit,
  ) async {
    final key = dateKey(previousWeekStart(now()));
    if (state.saving || state.progress == null || event.week != key) {
      return;
    }
    await _commit(
      (current) => current.copyWith(
        reviewedWeeks: <String>{...current.reviewedWeeks, key},
      ),
      emit,
      reward: true,
    );
  }

  Future<void> _commit(
    CompanionProgress Function(CompanionProgress) change,
    Emitter<CompanionState> emit, {
    bool reward = false,
  }) async {
    final before = state.progress?.careMarks ?? 0;
    emit(state.copyWith(saving: true, clearError: true));
    try {
      final progress = await repository.update(change);
      if (emit.isDone) {
        return;
      }
      final celebrate = reward && progress.careMarks > before;
      emit(
        state.copyWith(
          progress: progress,
          saving: false,
          now: now(),
          celebrating: celebrate,
          reward: celebrate
              ? CompanionReward(
                  id: ++_rewardId,
                  marks: progress.careMarks - before,
                  level: progress.level,
                  leveledUp: progress.level > 1 + before ~/ 10,
                  items: List<RoomItem>.unmodifiable(
                    RoomItem.values.where(
                      (item) =>
                          item.unlocked(progress.careMarks) &&
                          !item.unlocked(before),
                    ),
                  ),
                )
              : null,
        ),
      );
      if (celebrate) {
        _celebration?.cancel();
        _celebration = Timer(const Duration(seconds: 3), () {
          if (!isClosed) {
            add(const CompanionCelebrationFinished());
          }
        });
      }
      if (progress.room.values.any((item) => item.premium) &&
          (state.premium == .free || state.premium == .expired)) {
        add(CompanionPremiumChanged(state.premium));
      }
    } catch (error) {
      if (!emit.isDone) {
        emit(
          state.copyWith(
            saving: false,
            error: error is DomainFailure
                ? error
                : const DomainFailure(.storage),
          ),
        );
      }
    }
  }

  Future<void> _onJourneyRequested(
    CompanionJourneyRequested event,
    Emitter<CompanionState> emit,
  ) async {
    if (_syncingJourney) {
      _syncJourneyAgain = true;
      return;
    }
    if (state.progress?.hasPet != true) {
      return;
    }
    _syncingJourney = true;
    try {
      do {
        _syncJourneyAgain = false;
        final ledger = state.ledger;
        final currentTime = now();
        final progress = state.progress!;
        final observed = progress.journey.observeLedger(ledger, currentTime);
        final month = progress.plan?.month;
        final needsMonth =
            month != null && !observed.planMonths.contains(month);
        if (identical(observed, progress.journey) && !needsMonth) {
          continue;
        }
        final saved = await repository.update((current) {
          var journey = current.journey.observeLedger(ledger, currentTime);
          final planMonth = current.plan?.month;
          if (planMonth != null && !journey.planMonths.contains(planMonth)) {
            journey = journey.copyWith(
              planMonths: <String>{...journey.planMonths, planMonth},
            );
          }
          return current.copyWith(journey: journey);
        });
        if (emit.isDone) {
          return;
        }
        emit(state.copyWith(progress: saved));
      } while (_syncJourneyAgain);
    } catch (_) {
      if (!emit.isDone) {
        emit(state.copyWith(error: const DomainFailure(.storage)));
      }
    } finally {
      _syncingJourney = false;
    }
  }

  Future<void> _onQuestClaimed(
    CompanionQuestClaimed event,
    Emitter<CompanionState> emit,
  ) async {
    if (state.saving || state.progress?.hasPet != true) {
      return;
    }
    final quest = state.progress!.quest(event.track);
    if (!quest.ready || quest.stage != event.stage) {
      return;
    }
    await _commit(
      (current) {
        final latest = current.quest(event.track);
        if (!latest.ready || latest.stage != event.stage) {
          return current;
        }
        return current.copyWith(
          journey: current.journey.copyWith(
            claimedStages: <CompanionQuestTrack, int>{
              ...current.journey.claimedStages,
              event.track: event.stage + 1,
            },
          ),
        );
      },
      emit,
      reward: true,
    );
  }

  Future<void> _onPetInteracted(
    CompanionPetInteracted event,
    Emitter<CompanionState> emit,
  ) async {
    final today = dateKey(now());
    if (state.saving ||
        state.progress?.hasPet != true ||
        event.date != today ||
        state.progress!.journey.petDays.contains(today)) {
      return;
    }
    await _commit(
      (current) => current.copyWith(
        journey: current.journey.copyWith(
          petDays: <String>{...current.journey.petDays, today},
        ),
      ),
      emit,
      reward: true,
    );
  }

  void _onCelebrationFinished(
    CompanionCelebrationFinished event,
    Emitter<CompanionState> emit,
  ) => emit(state.copyWith(celebrating: false));

  void _onFailureDismissed(
    CompanionFailureDismissed event,
    Emitter<CompanionState> emit,
  ) => emit(state.copyWith(clearError: true));

  @override
  Future<void> close() async {
    _celebration?.cancel();
    await _subscription?.cancel();
    await super.close();
  }
}
