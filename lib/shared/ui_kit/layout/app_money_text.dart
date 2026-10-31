import 'package:cashify/shared/extensions/build_context_extensions.dart';
import 'package:cashify/shared/theme/foundations/app_typography.dart';
import 'package:flutter/material.dart';

/// Keeps long amounts readable without overflowing a compact summary.
class AppMoneyText extends StatelessWidget {
  const AppMoneyText(
    this.text, {
    super.key,
    this.style,
    this.textAlign = .start,
  });

  final String text;
  final TextStyle? style;
  final TextAlign textAlign;

  @override
  Widget build(BuildContext context) => Text(
    text,
    textAlign: textAlign,
    softWrap: true,
    style: (style ?? context.textTheme.titleMedium)?.copyWith(
      fontFamily: AppTypography.family,
      letterSpacing: 0,
      fontFeatures: AppTypography.figures,
    ),
  );
}
