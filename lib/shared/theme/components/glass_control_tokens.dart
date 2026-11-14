import 'package:material_ui/material_ui.dart';
import 'package:senfy/shared/extensions/build_context_extensions.dart';

abstract final class AppGlassControlTokens {
  static const labelSize = 14.0;
  static const iconSize = 18.0;
  static const labelGap = 6.0;
  static const horizontalPadding = 8.0;

  static Color trackFor(BuildContext context) => context.colorScheme.onSurface
      .withValues(alpha: MediaQuery.highContrastOf(context) ? .22 : .08);

  static Color thumbFor(BuildContext context) {
    final scheme = context.colorScheme;
    if (!context.isDark) {
      return scheme.surfaceContainerLowest;
    }
    // An opaque silver capsule stays distinct from the dark track. The glass
    // control derives dark selected text and icons from this light colour.
    return Color.alphaBlend(
      scheme.onSurface.withValues(
        alpha: MediaQuery.highContrastOf(context) ? 1 : .82,
      ),
      scheme.surface,
    );
  }

  static TextStyle labelFor(BuildContext context) =>
      (context.textTheme.labelLarge ?? const TextStyle()).copyWith(
        fontSize: labelSize,
        fontWeight: .w600,
        color: context.colorScheme.onSurface,
      );
}
