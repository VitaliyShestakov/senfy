import 'package:cashify/core/money.dart';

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
    if (value == ',' || value == '.') {
      return .decimal;
    }
    if (value == null || value.isEmpty) {
      return null;
    }
    return values.where((key) => key.character == value).firstOrNull;
  }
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
