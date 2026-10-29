import 'package:flutter/material.dart';

/// Repeated content inside a page that already owns the scroll view.
/// Standalone long lists should own a ListView or sliver builder.
class AppEmbeddedList<T> extends StatelessWidget {
  const AppEmbeddedList({
    super.key,
    required this.items,
    required this.itemBuilder,
    this.separatorBuilder,
  });

  final Iterable<T> items;
  final Widget Function(BuildContext context, T item) itemBuilder;
  final IndexedWidgetBuilder? separatorBuilder;

  @override
  Widget build(BuildContext context) {
    final values = items.toList(growable: false);
    return ListView.separated(
      padding: .zero,
      primary: false,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: values.length,
      itemBuilder: (context, index) => itemBuilder(context, values[index]),
      separatorBuilder: separatorBuilder ?? _noSeparator,
    );
  }

  static Widget _noSeparator(BuildContext context, int index) =>
      const SizedBox.shrink();
}
