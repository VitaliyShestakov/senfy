import 'package:material_ui/material_ui.dart';
import 'package:senfy/shared/extensions/build_context_extensions.dart';
import 'package:senfy/shared/ui_kit/layout/icon_badge.dart';

class AppBrandMark extends StatelessWidget {
  const AppBrandMark({super.key, this.size = 40, this.decoration});

  final double size;
  final BoxDecoration? decoration;

  @override
  Widget build(BuildContext context) => Semantics(
    image: true,
    label: context.l10n.appName,
    child: AppIconBadge(
      size: size,
      decoration: decoration,
      child: Image.asset(
        context.isDark ? 'assets/brand/mark-dark.png' : 'assets/brand/mark.png',
        width: size,
        height: size,
        excludeFromSemantics: true,
      ),
    ),
  );
}
