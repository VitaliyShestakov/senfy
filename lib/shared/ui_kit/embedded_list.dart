import 'package:flutter/material.dart';

/// Repeated content inside a page that already owns the scroll view.
/// Standalone long lists should own a ListView or sliver builder.
class AppEmbeddedList<T> extends StatefulWidget {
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
  State<AppEmbeddedList<T>> createState() => _AppEmbeddedListState<T>();
}

class _AppEmbeddedListState<T> extends State<AppEmbeddedList<T>> {
  // Only the enclosing page owns a stored scroll offset. Nested lists would
  // otherwise restore that page's offset under the same PageStorageKey.
  final ScrollController _controller = .new(keepScrollOffset: false);

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final values = widget.items.toList(growable: false);
    return ListView.separated(
      controller: _controller,
      padding: .zero,
      primary: false,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: values.length,
      itemBuilder: (context, index) =>
          widget.itemBuilder(context, values[index]),
      separatorBuilder: widget.separatorBuilder ?? _noSeparator,
    );
  }

  static Widget _noSeparator(BuildContext context, int index) =>
      const SizedBox.shrink();
}
