import 'package:cashify/core/money.dart';
import 'package:intl/intl.dart';

int _pow10(int digits) => BigInt.from(10).pow(digits).toInt();

extension CurrencyFormatting on Currency {
  String format(int minor, String locale, {bool compact = false}) {
    final scale = _pow10(digits);
    if (compact && minor.abs() >= 1000000 * scale) {
      final amount = NumberFormat.compact(locale: locale).format(minor / scale);
      return '$amount $symbol';
    }

    final formatter = NumberFormat.decimalPattern(locale);
    final magnitude = minor.abs();
    final whole = formatter.format(magnitude ~/ scale);
    final decimal = (magnitude % scale).toString().padLeft(digits, '0');
    final fraction = digits == 0
        ? ''
        : '${formatter.symbols.DECIMAL_SEP}$decimal';
    final sign = minor < 0 ? '−' : '';

    final pattern = formatter.symbols.CURRENCY_PATTERN.split(';').first;
    final currencyFirst =
        pattern.indexOf('¤') < pattern.indexOf(RegExp('[#0]'));
    final gap = pattern.contains(RegExp('[ \u00a0\u202f]')) ? ' ' : '';
    return currencyFirst
        ? '$sign$symbol$gap$whole$fraction'
        : '$sign$whole$fraction$gap$symbol';
  }

  String input(int minor) {
    final sign = minor < 0 ? '-' : '';
    final text = minor.abs().toString().padLeft(digits + 1, '0');
    if (digits == 0) {
      return '$sign$text';
    }

    final point = text.length - digits;
    final whole = text.substring(0, point);
    final fraction = text.substring(point);
    return '$sign$whole.$fraction';
  }
}
