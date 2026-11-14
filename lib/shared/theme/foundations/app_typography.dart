import 'package:material_ui/material_ui.dart';
import 'package:senfy/shared/extensions/build_context_extensions.dart';

abstract final class AppTypography {
  static const family = 'Inter';
  static const pickerFontSize = 22.0;
  static const pickerTitleFontSize = 22.0;
  static const figures = <FontFeature>[
    FontFeature.liningFigures(),
    FontFeature.tabularFigures(),
  ];

  static TextStyle sectionTitleFor(BuildContext context) =>
      (context.textTheme.titleMedium ?? const TextStyle()).copyWith(
        fontSize: 20,
        height: 1.25,
        fontWeight: .w700,
        color: context.colorScheme.onSurface,
      );

  static TextStyle compactSectionTitleFor(BuildContext context) =>
      sectionTitleFor(context).copyWith(fontSize: 18, fontWeight: .w600);

  static TextStyle amountStyleFor(BuildContext context) =>
      (context.textTheme.titleSmall ?? const TextStyle()).copyWith(
        fontFamily: family,
        fontSize: 15,
        fontWeight: .w600,
        letterSpacing: 0,
        fontFeatures: figures,
        color: context.colorScheme.onSurface,
      );

  static TextStyle pickerStyleFor(BuildContext context) => TextStyle(
    inherit: false,
    fontFamily: family,
    fontSize: pickerFontSize,
    height: 1.2,
    fontWeight: .w500,
    letterSpacing: 0,
    fontFeatures: figures,
    color: context.colorScheme.onSurface,
  );

  static TextStyle pickerTitleStyleFor(BuildContext context) =>
      (context.textTheme.titleLarge ?? const TextStyle()).copyWith(
        fontFamily: family,
        fontSize: pickerTitleFontSize,
        fontWeight: .w600,
        letterSpacing: -.2,
        height: 1.2,
        color: context.colorScheme.onSurface,
      );

  static TextStyle pickerActionStyleFor(BuildContext context) =>
      (context.textTheme.labelLarge ?? const TextStyle()).copyWith(
        fontFamily: family,
        fontSize: 15,
        fontWeight: .w600,
        height: 1.2,
        letterSpacing: 0,
      );
}
