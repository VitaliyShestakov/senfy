import 'package:cashify/shared/theme/components/amount_keypad_tokens.dart';
import 'package:cashify/shared/theme/components/sheet_header_tokens.dart';
import 'package:cashify/shared/theme/foundations/app_tokens.dart';
import 'package:flutter/material.dart';

abstract final class AppEntryEditorTokens {
  static const noteMaxLength = 500;

  static bool scrollEntireFormFor(BuildContext context, double height) {
    final header = AppSheetHeaderTokens.estimatedHeightFor(context);
    final keypad =
        AppAmountKeypadTokens.keyHeightFor(context, height) * 4 +
        AppAmountKeypadTokens.keypadGap * 3 +
        AppSpacing.sm * 2;
    return height < header + keypad + 160;
  }
}
