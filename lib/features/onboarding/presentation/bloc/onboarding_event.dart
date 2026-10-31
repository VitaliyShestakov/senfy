import 'package:cashify/features/ledger/domain/ledger.dart';

sealed class OnboardingEvent {
  const OnboardingEvent();
}

final class OnboardingLanguageSelected extends OnboardingEvent {
  const OnboardingLanguageSelected(this.language);

  final AppLanguage language;
}

final class OnboardingCurrencySelected extends OnboardingEvent {
  const OnboardingCurrencySelected(this.currency);

  final Currency currency;
}

final class OnboardingCompleteRequested extends OnboardingEvent {
  const OnboardingCompleteRequested();
}

final class OnboardingEffectHandled extends OnboardingEvent {
  const OnboardingEffectHandled(this.id);

  final int id;
}
