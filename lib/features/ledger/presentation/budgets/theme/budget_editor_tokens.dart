import 'package:cashify/shared/extensions/build_context_extensions.dart';
import 'package:cashify/shared/theme/components/amount_keypad_tokens.dart';
import 'package:cashify/shared/theme/components/outlined_action_tokens.dart';
import 'package:cashify/shared/theme/components/sheet_header_tokens.dart';
import 'package:cashify/shared/theme/foundations/app_tokens.dart';
import 'package:cashify/shared/theme/foundations/neutral_surface_theme.dart';
import 'package:flutter/material.dart';

abstract final class AppBudgetEditorTokens {
  static const headerPadding = EdgeInsets.fromLTRB(
    AppSpacing.xxl,
    AppSpacing.lg,
    AppSpacing.xxl,
    AppSpacing.md,
  );

  static ThemeData themeFor(ThemeData base) {
    final theme = AppNeutralSurfaceTheme.build(base);
    return theme.copyWith(
      inputDecorationTheme: theme.inputDecorationTheme.copyWith(
        filled: false,
        fillColor: AppColors.transparent,
        contentPadding: const .all(AppSpacing.lg),
      ),
    );
  }

  static bool scrollEntireFormFor(
    BuildContext context,
    double availableHeight,
  ) {
    final header = AppSheetHeaderTokens.estimatedHeightFor(context);
    final keypad =
        AppAmountKeypadTokens.keyHeightFor(context, availableHeight) * 4 +
        AppAmountKeypadTokens.keypadGap * 3 +
        AppSpacing.lg;
    return availableHeight < header + keypad + 180;
  }

  static ButtonStyle monthStyleFor(BuildContext context) =>
      AppOutlinedActionTokens.styleFor(context).copyWith(
        foregroundColor: WidgetStatePropertyAll(context.colorScheme.onSurface),
      );

  static TextStyle categoryFor(BuildContext context) =>
      (context.textTheme.titleMedium ?? const TextStyle()).copyWith(
        fontSize: 16,
        fontWeight: .w600,
        height: 1.3,
        letterSpacing: -.1,
        color: context.colorScheme.onSurface,
      );

  static BorderSide categoryBorderFor(BuildContext context) =>
      BorderSide(color: context.colorScheme.outlineVariant);
}
