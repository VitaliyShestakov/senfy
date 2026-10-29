import 'package:intl/intl.dart';

import '../../core/app_language.dart';
import '../../core/money.dart';

int _pow10(int digits) => BigInt.from(10).pow(digits).toInt();

extension CurrencyFormatting on Currency {
  String format(
    int minor,
    String locale, {
    bool compact = false,
  }) {
    final scale = _pow10(digits);
    if (compact && minor.abs() >= 1000000 * scale) {
      final amount = NumberFormat.compact(locale: locale).format(minor / scale);
      return '$amount $symbol';
    }

    final formatter = NumberFormat.decimalPattern(locale);
    final magnitude = minor.abs();
    final whole = formatter.format(magnitude ~/ scale);
    final decimal = (magnitude % scale).toString().padLeft(
      digits,
      '0',
    );
    final fraction = digits == 0
        ? ''
        : '${formatter.symbols.DECIMAL_SEP}$decimal';
    final sign = minor < 0 ? '−' : '';

    return locale.startsWith(AppLanguage.russian.code)
        ? '$sign$whole$fraction $symbol'
        : '$sign$symbol$whole$fraction';
  }

  String input(int minor) {
    final sign = minor < 0 ? '-' : '';
    final text = minor.abs().toString().padLeft(
      digits + 1,
      '0',
    );
    if (digits == 0) {
      return '$sign$text';
    }

    final point = text.length - digits;
    final whole = text.substring(
      0,
      point,
    );
    final fraction = text.substring(point);
    return '$sign$whole.$fraction';
  }
}
