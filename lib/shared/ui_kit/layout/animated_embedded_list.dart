import 'package:flutter/widgets.dart';
import 'package:senfy/shared/theme/components/list_motion_tokens.dart';
import 'package:senfy/shared/ui_kit/layout/list_item_transition.dart';

/// Animates changes to an existing list, never its initial presentation.
class AppAnimatedEmbeddedList<T, K extends Object> extends StatefulWidget {
  const AppAnimatedEmbeddedList({
    super.key,
    required this.items,
    required this.itemKey,
    required this.itemBuilder,
    this.separatorBuilder,
  });

  final Iterable<T> items;
  final K Function(T item) itemKey;
  final Widget Function(BuildContext context, T item) itemBuilder;
  final IndexedWidgetBuilder? separatorBuilder;

  @override
  State<AppAnimatedEmbeddedList<T, K>> createState() =>
      _AppAnimatedEmbeddedListState<T, K>();
}

class _AppAnimatedEmbeddedListState<T, K extends Object>
    extends State<AppAnimatedEmbeddedList<T, K>> {
  final ScrollController _scroll = .new(keepScrollOffset: false);
  GlobalKey<AnimatedListState> _listKey = .new();
  late List<T> _items;
  bool _reduceMotion = false;

  @override
  void initState() {
    super.initState();
    _items = List<T>.of(widget.items);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final reduced = AppListMotion.reduceMotionFor(context);
    if (reduced != _reduceMotion) {
      _reduceMotion = reduced;
      _reset(List<T>.of(widget.items));
    }
  }

  @override
  void didUpdateWidget(AppAnimatedEmbeddedList<T, K> oldWidget) {
    super.didUpdateWidget(oldWidget);
    final next = List<T>.of(widget.items);
    final nextKeys = Set<K>.of(next.map(widget.itemKey));
    final oldKeys = Set<K>.of(_items.map(oldWidget.itemKey));
    if (nextKeys.length != next.length) {
      throw StateError('List item keys must be unique');
    }
    final changes =
        nextKeys.difference(oldKeys).length +
        oldKeys.difference(nextKeys).length;
    final list = _listKey.currentState;
    if (_reduceMotion ||
        list == null ||
        changes > AppListMotion.maxAnimatedChanges) {
      _reset(next);
      return;
    }
    for (var index = _items.length - 1; index >= 0; index--) {
      if (!nextKeys.contains(oldWidget.itemKey(_items[index]))) {
        _remove(index, oldWidget, list);
      }
    }
    for (var index = 0; index < next.length; index++) {
      final item = next[index];
      final key = widget.itemKey(item);
      if (index < _items.length && widget.itemKey(_items[index]) == key) {
        _items[index] = item;
        continue;
      }
      final previous = _items.indexWhere(
        (existing) => widget.itemKey(existing) == key,
      );
      if (previous >= 0) {
        _remove(previous, oldWidget, list);
      }
      _items.insert(index, item);
      list.insertItem(index, duration: AppListMotion.duration);
    }
  }

  void _reset(List<T> next) {
    _items = next;
    _listKey = .new();
  }

  void _remove(
    int index,
    AppAnimatedEmbeddedList<T, K> previousWidget,
    AnimatedListState list,
  ) {
    final hadSeparator = index < _items.length - 1;
    final removed = _items.removeAt(index);
    final removalKey = UniqueKey();
    // Freeze the old builder too: an outgoing row still needs its old ledger.
    list.removeItem(
      index,
      (context, animation) => AppListItemTransition(
        key: removalKey,
        animation: animation,
        removing: true,
        child: _EmbeddedListRow<T, K>(
          configuration: previousWidget,
          item: removed,
          index: index,
          hasSeparator: hadSeparator,
        ),
      ),
      duration: AppListMotion.duration,
    );
  }

  @override
  void dispose() {
    _scroll.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedList(
      key: _listKey,
      controller: _scroll,
      padding: .zero,
      primary: false,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      initialItemCount: _items.length,
      itemBuilder: (context, index, animation) {
        final item = _items[index];
        return AppListItemTransition(
          key: ValueKey<K>(widget.itemKey(item)),
          animation: animation,
          child: _EmbeddedListRow<T, K>(
            configuration: widget,
            item: item,
            index: index,
            hasSeparator: index < _items.length - 1,
          ),
        );
      },
    );
  }
}

class _EmbeddedListRow<T, K extends Object> extends StatelessWidget {
  const _EmbeddedListRow({
    required this.configuration,
    required this.item,
    required this.index,
    required this.hasSeparator,
  });

  final AppAnimatedEmbeddedList<T, K> configuration;
  final T item;

  final int index;
  final bool hasSeparator;

  @override
  Widget build(BuildContext context) {
    final child = configuration.itemBuilder(context, item);
    final separator = configuration.separatorBuilder;
    if (!hasSeparator || separator == null) {
      return child;
    }
    // A row and its divider share one index and one animation. In-flight
    // removals cannot leave separate divider slots behind during insertion.
    return Column(
      mainAxisSize: .min,
      crossAxisAlignment: .stretch,
      children: <Widget>[child, separator(context, index)],
    );
  }
}
