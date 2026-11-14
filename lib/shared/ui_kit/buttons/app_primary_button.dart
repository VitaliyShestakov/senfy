import 'package:material_ui/material_ui.dart';

class AppPrimaryButton extends StatelessWidget {
  const AppPrimaryButton({
    super.key,
    required this.onPressed,
    required this.child,
    this.style,
  }) : icon = null;

  const AppPrimaryButton.icon({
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
      ? FilledButton(onPressed: onPressed, style: style, child: child)
      : FilledButton.icon(
          onPressed: onPressed,
          style: style,
          icon: icon!,
          label: child,
        );
}
