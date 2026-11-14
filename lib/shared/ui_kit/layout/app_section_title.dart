import 'package:material_ui/material_ui.dart';
import 'package:senfy/shared/extensions/build_context_extensions.dart';

class AppSectionTitle extends StatelessWidget {
  const AppSectionTitle(
    this.title, {
    super.key,
    this.trailing,
    this.style,
    this.padding = const EdgeInsets.only(top: 24, bottom: 12),
  });

  final String title;
  final Widget? trailing;
  final TextStyle? style;
  final EdgeInsets padding;

  @override
  Widget build(BuildContext context) => Padding(
    padding: padding,
    child: Row(
      children: [
        Expanded(
          child: Text(title, style: style ?? context.textTheme.titleMedium),
        ),
        ?trailing,
      ],
    ),
  );
}
