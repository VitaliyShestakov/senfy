import 'package:senfy/core/money.dart';

enum AmountInputKey {
  one('1'),
  two('2'),
  three('3'),
  four('4'),
  five('5'),
  six('6'),
  seven('7'),
  eight('8'),
  nine('9'),
  decimal('.'),
  zero('0'),
  backspace('');

  const AmountInputKey(this.character);

  final String character;

  static AmountInputKey? fromCharacter(String? value) {
    if (value == null || value.isEmpty) {
      return null;
    }
    final character = normalizeDecimalInput(value);
    return values.where((key) => key.character == character).firstOrNull;
  }
}

/// Normalizes decimal input without parsing or rounding financial values.
String normalizeDecimalInput(String text) {
  const asciiZero = 0x30;
  const digitZeros = <int>[
    asciiZero,
    0x0660, // Arabic-Indic.
    0x06f0, // Extended Arabic-Indic.
    0x0966, // Devanagari.
    0x0e50, // Thai.
    0xff10, // Full-width digits.
  ];
  const separators = <int>{0x2c, 0x2e, 0x066b, 0xff0c, 0xff0e};
  final normalized = StringBuffer();
  for (final rune in text.runes) {
    final zero = digitZeros
        .where((zero) => rune >= zero && rune <= zero + 9)
        .firstOrNull;
    if (zero != null) {
      normalized.writeCharCode(asciiZero + rune - zero);
    } else if (separators.contains(rune)) {
      normalized.write(AmountInputKey.decimal.character);
    } else {
      normalized.writeCharCode(rune);
    }
  }
  return normalized.toString();
}

/// Edits a decimal string without converting money through floating point.
String applyAmountInputKey(
  String input,
  AmountInputKey key, {
  required int fractionDigits,
}) {
  final text = input.replaceAll(',', '.');
  if (key == .backspace) {
    return text.isEmpty ? '' : text.substring(0, text.length - 1);
  }
  if (key == .decimal) {
    if (fractionDigits == 0 || text.contains('.')) {
      return text;
    }
    return text.isEmpty ? '0.' : '$text.';
  }
  final parts = text.split('.');
  if (parts.length == 2 && parts.last.length >= fractionDigits) {
    return text;
  }
  if (parts.length == 1 && text.length >= maxMinor.toString().length) {
    return text;
  }
  return text == '0' ? key.character : '$text${key.character}';
}

/// A trailing separator is an unfinished fraction, not a different amount.
String amountInputForValidation(String input) {
  final text = input.trim().replaceAll(',', '.');
  return text.endsWith('.') ? text.substring(0, text.length - 1) : text;
}
