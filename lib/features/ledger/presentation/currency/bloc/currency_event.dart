import 'package:cashify/features/ledger/domain/ledger.dart';

sealed class CurrencyEvent {
  const CurrencyEvent();
}

final class CurrencyTargetSelected extends CurrencyEvent {
  const CurrencyTargetSelected(this.target);

  final Currency target;
}

final class CurrencyRateChanged extends CurrencyEvent {
  const CurrencyRateChanged(this.rate);

  final String rate;
}

final class CurrencyLedgerUpdated extends CurrencyEvent {
  const CurrencyLedgerUpdated(this.ledger);

  final Ledger ledger;
}

final class CurrencyPreviewRequested extends CurrencyEvent {
  const CurrencyPreviewRequested();
}

final class CurrencyConversionRequested extends CurrencyEvent {
  const CurrencyConversionRequested();
}

final class CurrencyConversionConfirmed extends CurrencyEvent {
  const CurrencyConversionConfirmed();
}

final class CurrencyEffectHandled extends CurrencyEvent {
  const CurrencyEffectHandled(this.id);

  final int id;
}
