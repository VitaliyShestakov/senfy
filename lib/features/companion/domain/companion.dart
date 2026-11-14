import 'package:senfy/features/companion/domain/companion_journey.dart';
import 'package:senfy/features/ledger/domain/ledger.dart';

export 'package:senfy/features/companion/domain/companion_journey.dart';

enum PetSpecies {
  cat('cat'),
  dog('dog');

  const PetSpecies(this.code);

  final String code;
}

enum PetMood {
  neutral('neutral'),
  calm('calm'),
  concerned('concerned'),
  joyful('joyful');

  const PetMood(this.code);

  final String code;
}

enum RoomSlot {
  bed('bed'),
  rug('rug'),
  toy('toy'),
  floor('floor'),
  wall('wall'),
  wallpaper('wallpaper');

  const RoomSlot(this.code);

  final String code;
}

enum CompanionTask { dailyReview, weeklyReview, firstPlan }

enum DailyReviewChoice { recorded, noActivity }

enum RoomItem {
  simpleBed('simpleBed', RoomSlot.bed),
  simpleRug('simpleRug', RoomSlot.rug),
  ball('ball', RoomSlot.toy, marks: 1),
  stripedRug('stripedRug', RoomSlot.rug, marks: 3),
  fern('fern', RoomSlot.floor, marks: 5),
  wovenBed('wovenBed', RoomSlot.bed, marks: 7),
  garland('garland', RoomSlot.wall, marks: 10),
  plush('plush', RoomSlot.toy, marks: 14),
  bookStack('bookStack', RoomSlot.floor, marks: 20),
  sunPillow('sunPillow', RoomSlot.toy, marks: 30),
  flowerVase('flowerVase', RoomSlot.floor, marks: 45),
  dreamMobile('dreamMobile', RoomSlot.wall, marks: 65),
  leafRug('leafRug', RoomSlot.rug, marks: 90),
  patchworkBed('patchworkBed', RoomSlot.bed, marks: 120),
  starWallpaper('starWallpaper', RoomSlot.wallpaper, premium: true),
  cloudBed('cloudBed', RoomSlot.bed, premium: true),
  moonLamp('moonLamp', RoomSlot.floor, premium: true),
  constellation('constellation', RoomSlot.wall, premium: true);

  const RoomItem(this.code, this.slot, {this.marks = 0, this.premium = false});

  final String code;

  final RoomSlot slot;
  final int marks;
  final bool premium;

  bool unlocked(int careMarks) => !premium && careMarks >= marks;
}

class MonthlySpendingPlan {
  const MonthlySpendingPlan({
    required this.month,
    required this.currency,
    required this.limit,
  });

  final String month;
  final Currency currency;
  final int limit;

  bool appliesTo(DateTime now, Currency current) =>
      month == monthKey(now) && currency == current;
}

class CompanionProgress {
  CompanionProgress({
    this.species,
    this.name = '',
    Set<String> completedDays = const <String>{},
    Set<String> reviewedWeeks = const <String>{},
    this.firstPlanCompleted = false,
    this.plan,
    CompanionJourney? journey,
    Map<RoomSlot, RoomItem> room = const <RoomSlot, RoomItem>{
      RoomSlot.bed: RoomItem.simpleBed,
      RoomSlot.rug: RoomItem.simpleRug,
    },
  }) : completedDays = Set<String>.unmodifiable(completedDays),
       reviewedWeeks = Set<String>.unmodifiable(reviewedWeeks),
       room = Map<RoomSlot, RoomItem>.unmodifiable(room),
       journey = journey ?? CompanionJourney();

  final PetSpecies? species;
  final String name;
  final Set<String> completedDays;
  final Set<String> reviewedWeeks;
  final bool firstPlanCompleted;
  final MonthlySpendingPlan? plan;
  final Map<RoomSlot, RoomItem> room;
  final CompanionJourney journey;

  int get careMarks =>
      completedDays.length +
      reviewedWeeks.length +
      (firstPlanCompleted ? 1 : 0) +
      journey.petDays.length +
      journey.rewardMarks;

  int get level => 1 + careMarks ~/ 10;

  int get levelMarks => careMarks % 10;

  List<CompanionQuest> get quests =>
      List<CompanionQuest>.unmodifiable(CompanionQuestTrack.values.map(quest));

  CompanionQuest quest(CompanionQuestTrack track) => .new(
    track: track,
    stage: journey.claimedStages[track] ?? 0,
    current: switch (track) {
      .expenses =>
        journey.entries.values.where((type) => type == .expense).length,
      .income => journey.entries.values.where((type) => type == .income).length,
      .recordDays => journey.recordDays.length,
      .dailyReviews => completedDays.length,
      .weeklyReviews => reviewedWeeks.length,
      .petDays => journey.petDays.length,
      .decorationDays => journey.decorationDays.length,
      .backupDays => journey.backupDays.length,
      .planMonths => journey.planMonths.length,
    },
  );

  bool get hasPet => species != null;

  CompanionProgress copyWith({
    PetSpecies? species,
    String? name,
    Set<String>? completedDays,
    Set<String>? reviewedWeeks,
    bool? firstPlanCompleted,
    MonthlySpendingPlan? plan,
    bool clearPlan = false,
    Map<RoomSlot, RoomItem>? room,
    CompanionJourney? journey,
  }) => .new(
    species: species ?? this.species,
    name: name ?? this.name,
    completedDays: completedDays ?? this.completedDays,
    reviewedWeeks: reviewedWeeks ?? this.reviewedWeeks,
    firstPlanCompleted: firstPlanCompleted ?? this.firstPlanCompleted,
    plan: clearPlan ? null : plan ?? this.plan,
    room: room ?? this.room,
    journey: journey ?? this.journey,
  );

  CompanionProgress withoutPremiumDecor() => copyWith(
    room: <RoomSlot, RoomItem>{
      for (final entry in room.entries)
        if (!entry.value.premium) entry.key: entry.value,
      if (room[RoomSlot.bed]?.premium ?? false)
        RoomSlot.bed: RoomItem.simpleBed,
    },
  );
}

class CompanionBudget {
  CompanionBudget({
    required Ledger ledger,
    required CompanionProgress progress,
    required DateTime now,
  }) : plan = progress.plan?.appliesTo(now, ledger.currency) == true
           ? progress.plan
           : null,
       daysInMonth = DateTime(now.year, now.month + 1, 0).day,
       elapsedDays = now.day,
       spent = ledger.entries
           .where(
             (entry) =>
                 entry.type == .expense &&
                 entry.date.startsWith('${monthKey(now)}-') &&
                 entry.date.compareTo(dateKey(now)) <= 0,
           )
           .fold(0, (sum, entry) => sum + entry.amount);

  final MonthlySpendingPlan? plan;
  final int daysInMonth;
  final int elapsedDays;
  final int spent;

  int? get remaining => plan == null ? null : plan!.limit - spent;

  bool get abovePace {
    final limit = plan?.limit;
    if (limit == null) {
      return false;
    }
    // BigInt preserves money arithmetic even at the supported amount limit.
    return spent > limit ||
        BigInt.from(spent) * BigInt.from(daysInMonth) * BigInt.from(10) >
            BigInt.from(limit) * BigInt.from(elapsedDays) * BigInt.from(11);
  }

  PetMood get mood => plan == null
      ? .neutral
      : abovePace
      ? .concerned
      : .calm;
}

DateTime previousWeekStart(DateTime now) =>
    DateTime(now.year, now.month, now.day - now.weekday - 6);

class CompanionWeek {
  CompanionWeek(Ledger ledger, DateTime now) {
    final start = previousWeekStart(now);
    final end = DateTime(start.year, start.month, start.day + 7);
    startDate = start;
    endDate = DateTime(start.year, start.month, start.day + 6);
    key = dateKey(start);
    final totals = <String, int>{};
    var incoming = 0;
    var outgoing = 0;
    for (final entry in ledger.entries) {
      if (entry.date.compareTo(dateKey(start)) < 0 ||
          entry.date.compareTo(dateKey(end)) >= 0) {
        continue;
      }
      if (entry.type == .income) {
        incoming += entry.amount;
      } else {
        outgoing += entry.amount;
        totals.update(
          entry.categoryId,
          (amount) => amount + entry.amount,
          ifAbsent: () => entry.amount,
        );
      }
    }
    income = incoming;
    expense = outgoing;
    final sorted = totals.entries.toList()
      ..sort((a, b) {
        final amount = b.value.compareTo(a.value);
        return amount == 0 ? a.key.compareTo(b.key) : amount;
      });
    largestCategoryId = sorted.firstOrNull?.key;
  }

  late final String key;
  late final DateTime startDate;
  late final DateTime endDate;
  late final int income;
  late final int expense;
  late final String? largestCategoryId;
}
