import 'package:senfy/features/companion/domain/companion.dart';
import 'package:senfy/features/ledger/domain/ledger.dart';
import 'package:senfy/features/subscription/domain/subscription.dart';

sealed class CompanionEvent {
  const CompanionEvent();
}

final class CompanionStarted extends CompanionEvent {
  const CompanionStarted();
}

final class CompanionProgressObserved extends CompanionEvent {
  const CompanionProgressObserved(this.progress);

  final CompanionProgress progress;
}

final class CompanionLedgerChanged extends CompanionEvent {
  const CompanionLedgerChanged(this.ledger);

  final Ledger ledger;
}

final class CompanionPremiumChanged extends CompanionEvent {
  const CompanionPremiumChanged(this.status);

  final PremiumStatus status;
}

final class CompanionCalendarChanged extends CompanionEvent {
  const CompanionCalendarChanged();
}

final class CompanionPlanSubmitted extends CompanionEvent {
  const CompanionPlanSubmitted(this.amount, this.currency, this.month);

  final String amount;
  final Currency currency;

  final String month;
}

final class CompanionDayReviewed extends CompanionEvent {
  const CompanionDayReviewed(this.choice, this.date);

  final DailyReviewChoice choice;
  final String date;
}

final class CompanionWeekReviewed extends CompanionEvent {
  const CompanionWeekReviewed(this.week);

  final String week;
}

final class CompanionCelebrationFinished extends CompanionEvent {
  const CompanionCelebrationFinished();
}

final class CompanionFailureDismissed extends CompanionEvent {
  const CompanionFailureDismissed();
}

final class CompanionJourneyRequested extends CompanionEvent {
  const CompanionJourneyRequested();
}

final class CompanionQuestClaimed extends CompanionEvent {
  const CompanionQuestClaimed(this.track, this.stage);

  final CompanionQuestTrack track;
  final int stage;
}

final class CompanionPetInteracted extends CompanionEvent {
  const CompanionPetInteracted(this.date);

  final String date;
}
