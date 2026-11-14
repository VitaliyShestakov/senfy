import 'package:material_ui/material_ui.dart';

class AppSecondaryButton extends StatelessWidget {
  const AppSecondaryButton({
    super.key,
    required this.onPressed,
    required this.child,
    this.style,
  }) : icon = null;

  const AppSecondaryButton.icon({
    super.key,
    required this.onPressed,
    required Widget label,
    required this.icon,
    this.style,
  }) : child = label;

  final VoidCallback? onPressed;
  final Widget child;
  final Widget? icon;
  final ButtonStyle? style;

  @override
  Widget build(BuildContext context) => icon == null
      ? OutlinedButton(onPressed: onPressed, style: style, child: child)
      : OutlinedButton.icon(
          onPressed: onPressed,
          style: style,
          icon: icon!,
          label: child,
        );
}
