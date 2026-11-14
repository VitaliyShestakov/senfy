import 'package:material_ui/material_ui.dart';

/// An eagerly built, finite wrapping layout with typed items.
class AppWrapBuilder<T> extends StatelessWidget {
  const AppWrapBuilder({
    super.key,
    required this.items,
    required this.itemBuilder,
    this.spacing = 0,
    this.runSpacing = 0,
  });

  final Iterable<T> items;
  final Widget Function(BuildContext context, T item) itemBuilder;
  final double spacing;
  final double runSpacing;

  @override
  Widget build(BuildContext context) {
    final values = items.toList(growable: false);
    return Wrap(
      spacing: spacing,
      runSpacing: runSpacing,
      children: List<Widget>.generate(
        values.length,
        (index) => itemBuilder(context, values[index]),
        growable: false,
      ),
    );
  }
}
