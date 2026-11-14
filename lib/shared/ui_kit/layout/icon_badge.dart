import 'package:material_ui/material_ui.dart';
import 'package:senfy/shared/extensions/build_context_extensions.dart';
import 'package:senfy/shared/theme/foundations/app_tokens.dart';

/// A shared, theme-backed surface for preference icons and brand marks.
class AppIconBadge extends StatelessWidget {
  const AppIconBadge({
    super.key,
    required this.child,
    this.size = AppSizes.listLeadingSize,
    this.decoration,
  });

  final Widget child;
  final double size;
  final BoxDecoration? decoration;

  @override
  Widget build(BuildContext context) => Container(
    width: size,
    height: size,
    alignment: .center,
    decoration:
        decoration ??
        BoxDecoration(
          color: context.colorScheme.surfaceContainerLow,
          borderRadius: .circular(AppRadii.badge),
        ),
    child: child,
  );
}
