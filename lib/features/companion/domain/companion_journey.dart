import 'package:senfy/features/ledger/domain/ledger.dart';

enum CompanionQuestTrack {
  expenses('expenses', <int>[1, 10, 25, 50, 100, 200, 500, 1000], 500),
  income('income', <int>[1, 5, 10, 25, 50, 100], 100),
  recordDays('recordDays', <int>[3, 7, 14, 30, 60, 100], 30),
  dailyReviews('dailyReviews', <int>[3, 7, 14, 30, 60, 100], 30),
  weeklyReviews('weeklyReviews', <int>[1, 4, 8, 12, 24, 52], 12),
  petDays('petDays', <int>[1, 3, 7, 14, 30, 60], 30),
  decorationDays('decorationDays', <int>[1, 3, 7, 14, 30, 60], 30),
  backupDays('backupDays', <int>[1, 3, 7, 14, 30, 60], 30),
  planMonths('planMonths', <int>[1, 3, 6, 12], 3);

  const CompanionQuestTrack(this.code, this.milestones, this.repeatStep);

  final String code;
  final List<int> milestones;
  final int repeatStep;

  int targetFor(int stage) => stage < milestones.length
      ? milestones[stage]
      : milestones.last + (stage - milestones.length + 1) * repeatStep;

  int rewardFor(int stage) => 2 + stage.clamp(0, 6);

  int earnedMarks(int claimedStages) {
    final growing = claimedStages.clamp(0, 7);
    return growing * (growing + 3) ~/ 2 +
        (claimedStages - growing) * rewardFor(7);
  }
}

class CompanionQuest {
  const CompanionQuest({
    required this.track,
    required this.stage,
    required this.current,
  });

  final CompanionQuestTrack track;
  final int stage;
  final int current;

  int get target => track.targetFor(stage);

  int get reward => track.rewardFor(stage);

  bool get ready => current >= target;

  double get fraction => (current / target).clamp(0, 1);
}

class CompanionJourney {
  CompanionJourney({
    Map<String, EntryType> entries = const <String, EntryType>{},
    Set<String> recordDays = const <String>{},
    Set<String> petDays = const <String>{},
    Set<String> decorationDays = const <String>{},
    Set<String> backupDays = const <String>{},
    Set<String> planMonths = const <String>{},
    Map<CompanionQuestTrack, int> claimedStages =
        const <CompanionQuestTrack, int>{},
  }) : entries = Map<String, EntryType>.unmodifiable(entries),
       recordDays = Set<String>.unmodifiable(recordDays),
       petDays = Set<String>.unmodifiable(petDays),
       decorationDays = Set<String>.unmodifiable(decorationDays),
       backupDays = Set<String>.unmodifiable(backupDays),
       planMonths = Set<String>.unmodifiable(planMonths),
       claimedStages = Map<CompanionQuestTrack, int>.unmodifiable(
         claimedStages,
       );

  final Map<String, EntryType> entries;
  final Set<String> recordDays;
  final Set<String> petDays;
  final Set<String> decorationDays;
  final Set<String> backupDays;
  final Set<String> planMonths;
  final Map<CompanionQuestTrack, int> claimedStages;

  int get rewardMarks => claimedStages.entries.fold(
    0,
    (sum, entry) => sum + entry.key.earnedMarks(entry.value),
  );

  CompanionJourney copyWith({
    Map<String, EntryType>? entries,
    Set<String>? recordDays,
    Set<String>? petDays,
    Set<String>? decorationDays,
    Set<String>? backupDays,
    Set<String>? planMonths,
    Map<CompanionQuestTrack, int>? claimedStages,
  }) => .new(
    entries: entries ?? this.entries,
    recordDays: recordDays ?? this.recordDays,
    petDays: petDays ?? this.petDays,
    decorationDays: decorationDays ?? this.decorationDays,
    backupDays: backupDays ?? this.backupDays,
    planMonths: planMonths ?? this.planMonths,
    claimedStages: claimedStages ?? this.claimedStages,
  );

  CompanionJourney observeLedger(Ledger ledger, DateTime now) {
    final today = dateKey(now);
    final added = <String, EntryType>{};
    for (final entry in ledger.entries) {
      if (!entries.containsKey(entry.id) && entry.date.compareTo(today) <= 0) {
        added[entry.id] = entry.type;
      }
    }
    if (added.isEmpty) {
      return this;
    }
    return copyWith(
      entries: <String, EntryType>{...entries, ...added},
      recordDays: <String>{...recordDays, today},
    );
  }
}
