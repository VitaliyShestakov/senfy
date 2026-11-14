import 'package:material_ui/material_ui.dart';
import 'package:senfy/shared/theme/foundations/app_tokens.dart';

class AppTintedIcon extends StatelessWidget {
  const AppTintedIcon({
    super.key,
    required this.icon,
    required this.color,
    this.size = 44,
    this.iconSize,
  });

  final IconData icon;
  final Color color;
  final double size;
  final double? iconSize;

  @override
  Widget build(BuildContext context) => Container(
    width: size,
    height: size,
    decoration: BoxDecoration(
      color: color.withValues(alpha: .14),
      borderRadius: .circular(AppRadii.badge),
    ),
    child: Icon(icon, color: color, size: iconSize ?? size * .5),
  );
}
