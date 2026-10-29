import 'failures.dart';

const maxMinor = 9000000000000000;

enum Currency {
  rub(
    'RUB',
    2,
    '₽',
  ),
  usd(
    'USD',
    2,
    '\$',
  ),
  eur(
    'EUR',
    2,
    '€',
  ),
  gbp(
    'GBP',
    2,
    '£',
  ),
  cny(
    'CNY',
    2,
    '¥',
  ),
  jpy(
    'JPY',
    0,
    '¥',
  ),
  kzt(
    'KZT',
    2,
    '₸',
  ),
  byn(
    'BYN',
    2,
    'Br',
  ),
  gel(
    'GEL',
    2,
    '₾',
  ),
  amd(
    'AMD',
    2,
    '֏',
  ),
  turkishLira(
    'TRY',
    2,
    '₺',
  ),
  aed(
    'AED',
    2,
    'د.إ',
  ),
  kwd(
    'KWD',
    3,
    'د.ك',
  );

  const Currency(
    this.code,
    this.digits,
    this.symbol,
  );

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
  final normalized = text.trim().replaceAll(
    ',',
    '.',
  );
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
        fraction
                .padRight(
                  currency.digits,
                  '0',
                )
                .isEmpty
            ? '0'
            : fraction.padRight(
                currency.digits,
                '0',
              ),
      );
  if (value <= BigInt.zero || value > BigInt.from(maxMinor)) {
    throw const DomainFailure(.amount);
  }
  return value.toInt();
}

class ExchangeRate {
  ExchangeRate._(
    this.numerator,
    this.denominator,
  );

  final BigInt numerator;
  final BigInt denominator;

  factory ExchangeRate.parse(String input) {
    final value = input.trim().replaceAll(
      ',',
      '.',
    );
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

  int convert(
    int minor,
    Currency from,
    Currency to,
  ) {
    final n = BigInt.from(minor) * numerator * BigInt.from(_pow10(to.digits));
    final d = denominator * BigInt.from(_pow10(from.digits));
    final result = (n * BigInt.two + d) ~/ (d * BigInt.two);
    if (result > BigInt.from(maxMinor)) {
      throw const DomainFailure(.overflow);
    }
    return result.toInt();
  }
}
