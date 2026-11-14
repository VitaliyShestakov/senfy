import 'package:material_ui/material_ui.dart';
import 'package:senfy/shared/extensions/build_context_extensions.dart';
import 'package:senfy/shared/theme/foundations/app_typography.dart';

abstract final class AppPreferenceDropdownTokens {
  static const menuMaxHeight = 280.0;
  static const duration = Duration(milliseconds: 180);

  static TextStyle textStyleFor(BuildContext context) =>
      (context.textTheme.bodyLarge ?? const TextStyle()).copyWith(
        fontFamily: AppTypography.family,
        fontSize: 16,
        fontWeight: .w500,
        height: 1.3,
        letterSpacing: 0,
        fontFeatures: AppTypography.figures,
        color: context.colorScheme.onSurface,
      );
}
