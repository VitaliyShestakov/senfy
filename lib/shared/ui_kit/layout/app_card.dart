import 'package:cashify/shared/extensions/build_context_extensions.dart';
import 'package:cashify/shared/theme/foundations/app_tokens.dart';
import 'package:flutter/material.dart';

class AppCard extends StatelessWidget {
  const AppCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(20),
    this.color,
    this.border,
    this.shadows = const [],
  });

  final Widget child;
  final EdgeInsets padding;
  final Color? color;
  final BorderSide? border;
  final List<BoxShadow> shadows;

  @override
  Widget build(BuildContext context) => DecoratedBox(
    decoration: BoxDecoration(
      borderRadius: .circular(AppRadii.card),
      boxShadow: shadows,
    ),
    child: Material(
      color: color ?? context.colorScheme.surface,
      clipBehavior: .antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: .circular(AppRadii.card),
        side:
            border ??
            BorderSide(
              color: context.colorScheme.outlineVariant.withValues(alpha: .35),
            ),
      ),
      child: Padding(padding: padding, child: child),
    ),
  );
}
