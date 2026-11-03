import 'package:senfy/core/failures.dart';

const maxMinor = 9000000000000000;

enum Currency {
  rub('RUB', 2, '₽'),
  usd('USD', 2, '\$'),
  eur('EUR', 2, '€'),
  gbp('GBP', 2, '£'),
  cny('CNY', 2, '¥'),
  jpy('JPY', 0, '¥'),
  kzt('KZT', 2, '₸'),
  byn('BYN', 2, 'Br'),
  gel('GEL', 2, '₾'),
  amd('AMD', 2, '֏'),
  turkishLira('TRY', 2, '₺'),
  aed('AED', 2, 'د.إ'),
  kwd('KWD', 3, 'د.ك'),
  brl('BRL', 2, 'R\$'),
  pln('PLN', 2, 'zł'),
  nok('NOK', 2, 'kr'),
  myr('MYR', 2, 'RM'),
  uah('UAH', 2, '₴'),
  azn('AZN', 2, '₼'),
  kgs('KGS', 2, 'KGS'),
  mdl('MDL', 2, 'MDL'),
  tjs('TJS', 2, 'TJS'),
  tmt('TMT', 2, 'TMT'),
  uzs('UZS', 2, 'soʼm'),
  cad('CAD', 2, 'CA\$'),
  aud('AUD', 2, 'A\$'),
  nzd('NZD', 2, 'NZ\$'),
  chf('CHF', 2, 'CHF'),
  sgd('SGD', 2, 'S\$'),
  hkd('HKD', 2, 'HK\$'),
  mxn('MXN', 2, 'MX\$'),
  ars('ARS', 2, 'AR\$'),
  clp('CLP', 0, 'CL\$'),
  cop('COP', 2, 'CO\$'),
  pen('PEN', 2, 'S/'),
  krw('KRW', 0, '₩'),
  twd('TWD', 2, 'NT\$'),
  sek('SEK', 2, 'kr'),
  dkk('DKK', 2, 'kr'),
  czk('CZK', 2, 'Kč'),
  ron('RON', 2, 'lei'),
  idr('IDR', 2, 'Rp'),
  vnd('VND', 0, '₫'),
  thb('THB', 2, '฿'),
  inr('INR', 2, '₹'),
  sar('SAR', 2, 'ر.س'),
  qar('QAR', 2, 'ر.ق'),
  bhd('BHD', 3, 'د.ب'),
  omr('OMR', 3, 'ر.ع.'),
  ils('ILS', 2, '₪'),
  huf('HUF', 2, 'Ft');

  const Currency(this.code, this.digits, this.symbol);

  final String code;
  final int digits;
  final String symbol;

  static Currency fromCode(String code) => values.firstWhere(
    (currency) => currency.code == code,
    orElse: () => throw const DomainFailure(.settings),
  );
}

int _pow10(int digits) => BigInt.from(10).pow(digits).toInt();

int parseMoney(String text, Currency currency) {
  final normalized = text.trim().replaceAll(',', '.');
  if (!RegExp(r'^\d+(\.\d+)?$').hasMatch(normalized)) {
    throw const DomainFailure(.amount);
  }
  final parts = normalized.split('.');
  final fraction = parts.length == 2 ? parts[1] : '';
  if (fraction.length > currency.digits) {
    throw const DomainFailure(.precision);
  }
  final value =
      BigInt.parse(parts[0]) * BigInt.from(_pow10(currency.digits)) +
      BigInt.parse(
        fraction.padRight(currency.digits, '0').isEmpty
            ? '0'
            : fraction.padRight(currency.digits, '0'),
      );
  if (value <= BigInt.zero || value > BigInt.from(maxMinor)) {
    throw const DomainFailure(.amount);
  }
  return value.toInt();
}

class ExchangeRate {
  ExchangeRate._(this.numerator, this.denominator);

  final BigInt numerator;
  final BigInt denominator;

  factory ExchangeRate.parse(String input) {
    final value = input.trim().replaceAll(',', '.');
    if (!RegExp(r'^\d{1,12}(\.\d{1,12})?$').hasMatch(value)) {
      throw const DomainFailure(.rate);
    }
    final parts = value.split('.');
    final numerator = BigInt.parse(parts.join());
    if (numerator <= BigInt.zero) {
      throw const DomainFailure(.rate);
    }
    return ExchangeRate._(
      numerator,
      BigInt.from(10).pow(parts.length == 1 ? 0 : parts[1].length),
    );
  }

  int convert(int minor, Currency from, Currency to) {
    final n = BigInt.from(minor) * numerator * BigInt.from(_pow10(to.digits));
    final d = denominator * BigInt.from(_pow10(from.digits));
    final result = (n * BigInt.two + d) ~/ (d * BigInt.two);
    if (result > BigInt.from(maxMinor)) {
      throw const DomainFailure(.overflow);
    }
    return result.toInt();
  }
}
