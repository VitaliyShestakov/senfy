import 'package:senfy/features/companion/domain/companion.dart';
import 'package:senfy/features/ledger/domain/ledger.dart';
import 'package:senfy/features/subscription/domain/subscription.dart';

class CompanionReward {
  const CompanionReward({
    required this.id,
    required this.marks,
    required this.level,
    required this.leveledUp,
    required this.items,
  });

  final int id;
  final int marks;
  final int level;
  final bool leveledUp;
  final List<RoomItem> items;
}

class CompanionState {
  const CompanionState({
    required this.ledger,
    required this.now,
    required this.premium,
    this.progress,
    this.loading = true,
    this.saving = false,
    this.celebrating = false,
    this.error,
    this.reward,
  });

  final Ledger ledger;
  final DateTime now;
  final PremiumStatus premium;
  final CompanionProgress? progress;
  final bool loading;
  final bool saving;
  final bool celebrating;
  final DomainFailure? error;
  final CompanionReward? reward;

  int get readyQuests =>
      progress?.quests.where((quest) => quest.ready).length ?? 0;

  CompanionBudget get budget => CompanionBudget(
    ledger: ledger,
    progress: progress ?? CompanionProgress(),
    now: now,
  );

  CompanionWeek get week => CompanionWeek(ledger, now);

  PetMood get mood => celebrating ? .joyful : budget.mood;

  bool get dailyDone => progress?.completedDays.contains(dateKey(now)) ?? false;

  bool get weeklyDone => progress?.reviewedWeeks.contains(week.key) ?? false;

  bool get hasTodayEntries =>
      ledger.entries.any((entry) => entry.date == dateKey(now));

  CompanionState copyWith({
    Ledger? ledger,
    DateTime? now,
    PremiumStatus? premium,
    CompanionProgress? progress,
    bool? loading,
    bool? saving,
    bool? celebrating,
    DomainFailure? error,
    bool clearError = false,
    CompanionReward? reward,
  }) => .new(
    ledger: ledger ?? this.ledger,
    now: now ?? this.now,
    premium: premium ?? this.premium,
    progress: progress ?? this.progress,
    loading: loading ?? this.loading,
    saving: saving ?? this.saving,
    celebrating: celebrating ?? this.celebrating,
    error: clearError ? null : error ?? this.error,
    reward: reward ?? this.reward,
  );
}
