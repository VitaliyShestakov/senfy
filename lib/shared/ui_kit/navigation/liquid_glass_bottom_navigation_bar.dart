import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:g1455/g1455.dart';
import 'package:material_ui/material_ui.dart';
import 'package:senfy/shared/theme/components/floating_glass_tokens.dart';
import 'package:senfy/shared/theme/components/glass_navigation_tokens.dart';
import 'package:senfy/shared/theme/foundations/app_tokens.dart';
import 'package:senfy/shared/ui_kit/navigation/floating_navigation_selection.dart';
import 'package:senfy/shared/ui_kit/navigation/navigation_glass_drop.dart';
import 'package:senfy/shared/ui_kit/navigation/navigation_item.dart';

class LiquidGlassBottomNavigationBar<T extends Enum> extends StatefulWidget {
  const LiquidGlassBottomNavigationBar({
    super.key,
    required this.items,
    required this.selected,
    required this.onSelected,
    required this.actionLabel,
    required this.onAction,
    this.actionKey,
    this.actionIcon = Icons.add_rounded,
  });

  final List<AppNavigationItem<T>> items;
  final T selected;
  final ValueChanged<T> onSelected;
  final String actionLabel;
  final VoidCallback onAction;
  final Key? actionKey;
  final IconData actionIcon;

  @override
  State<LiquidGlassBottomNavigationBar<T>> createState() =>
      _LiquidGlassBottomNavigationBarState<T>();
}

class _LiquidGlassBottomNavigationBarState<T extends Enum>
    extends State<LiquidGlassBottomNavigationBar<T>> {
  final ValueNotifier<({double start, bool tracking})?> _dropPosition = .new(
    null,
  );
  T? _pendingSelection;
  int? _pressedSlot;
  int? _pointer;
  int? _downSlot;
  double _downX = 0;
  Offset _downPosition = Offset.zero;

  T get _visualSelection => _pendingSelection ?? widget.selected;

  @override
  void didUpdateWidget(LiquidGlassBottomNavigationBar<T> oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (_pendingSelection == widget.selected) {
      _pendingSelection = null;
    }
  }

  @override
  void dispose() {
    _dropPosition.dispose();
    super.dispose();
  }

  void _onPointerDown(PointerDownEvent event, _NavigationGeometry geometry) {
    if (_pointer != null || event.buttons != kPrimaryButton) {
      return;
    }
    _pointer = event.pointer;
    _downPosition = event.localPosition;
    _downX = geometry.logicalX(event.localPosition);
    final slot = geometry.slotAt(_downX);
    _downSlot = slot;
    // The central action never starts a tab-selection gesture.
    if (slot == geometry.center) {
      return;
    }
    _dropPosition.value = (start: geometry.startFor(slot), tracking: false);
    setState(() => _pressedSlot = slot);
  }

  void _onPointerMove(PointerMoveEvent event, _NavigationGeometry geometry) {
    if (_pointer != event.pointer || _downSlot == geometry.center) {
      return;
    }
    final x = geometry.logicalX(event.localPosition);
    final slot = geometry.slotAt(x);
    if ((x - _downX).abs() < AppGlassNavigationTokens.dragSlop &&
        _dropPosition.value?.tracking != true) {
      return;
    }
    if (_pressedSlot != slot) {
      setState(() => _pressedSlot = slot);
    }
    _dropPosition.value = (
      start: (x - geometry.dropWidthFor(slot) / 2)
          .clamp(0.0, geometry.width - geometry.dropWidthFor(slot))
          .toDouble(),
      tracking: true,
    );
  }

  void _onPointerUp(PointerUpEvent event, _NavigationGeometry geometry) {
    if (_pointer != event.pointer) {
      return;
    }
    final dragging = _dropPosition.value?.tracking ?? false;
    final slot = dragging
        ? geometry.slotAt(geometry.logicalX(event.localPosition))
        : _downSlot;
    if (!geometry.contains(event.localPosition) || slot == null) {
      _clearPress();
      return;
    }
    if (slot == geometry.center) {
      // Crossing the action while dragging never opens an editor.
      if (dragging ||
          geometry.slotAt(geometry.logicalX(event.localPosition)) !=
              geometry.center ||
          (event.localPosition - _downPosition).distance > kTouchSlop) {
        _clearPress();
      } else {
        _activateAction();
      }
      return;
    }
    final index = slot < geometry.center ? slot : slot - 1;
    _select(widget.items[index].value);
  }

  void _onPointerCancel(PointerCancelEvent event) {
    if (_pointer == event.pointer) {
      _clearPress();
    }
  }

  void _clearPress() {
    _pointer = null;
    _downSlot = null;
    if (_pressedSlot != null) {
      setState(() => _pressedSlot = null);
    }
    _dropPosition.value = null;
  }

  void _activateAction() {
    _clearPress();
    widget.onAction();
  }

  void _select(T value) {
    final changed = value != _visualSelection || value != widget.selected;
    // Commit the visual destination before releasing the pointer position.
    // Bloc confirmation may arrive on a later rebuild.
    setState(() {
      _pendingSelection = value == widget.selected ? null : value;
    });
    _clearPress();
    if (changed) {
      widget.onSelected(value);
    }
  }

  @override
  Widget build(BuildContext context) {
    if (widget.items.length < 2 || widget.items.length.isOdd) {
      throw ArgumentError.value(
        widget.items.length,
        'items.length',
        'Navigation requires an even number of destinations, at least two',
      );
    }

    final height = AppGlassNavigationTokens.heightFor(context);
    final radius = BorderRadius.circular(height / 2);
    return SafeArea(
      top: false,
      child: Padding(
        padding: const .symmetric(
          horizontal: AppGlassNavigationTokens.horizontalMargin,
          vertical: AppGlassNavigationTokens.verticalMargin,
        ),
        child: Center(
          heightFactor: 1,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: AppSizes.contentWidth),
            child: SizedBox(
              width: double.infinity,
              height: height,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  borderRadius: radius,
                  boxShadow: AppGlassNavigationTokens.shadowsFor(context),
                ),
                child: DecoratedBox(
                  position: .foreground,
                  decoration: BoxDecoration(
                    borderRadius: radius,
                    border: Border.fromBorderSide(
                      AppGlassNavigationTokens.outlineFor(context),
                    ),
                  ),
                  child: GlassSurface(
                    borderRadius: radius,
                    finish: AppFloatingGlassTokens.finishFor(context),
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        borderRadius: radius,
                        color: AppFloatingGlassTokens.overlayFor(context),
                      ),
                      child: Material(
                        type: .transparency,
                        child: Padding(
                          padding: const .all(AppGlassNavigationTokens.inset),
                          child: LayoutBuilder(
                            builder: (context, constraints) =>
                                _GlassNavigationContents<T>(
                                  constraints: constraints,
                                  items: widget.items,
                                  selected: _visualSelection,
                                  pressedSlot: _pressedSlot,
                                  actionLabel: widget.actionLabel,
                                  actionIcon: widget.actionIcon,
                                  actionKey: widget.actionKey,
                                  dropPosition: _dropPosition,
                                  onPointerDown: _onPointerDown,
                                  onPointerMove: _onPointerMove,
                                  onPointerUp: _onPointerUp,
                                  onPointerCancel: _onPointerCancel,
                                  onAction: _activateAction,
                                  onSelected: _select,
                                ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _GlassNavigationAction extends StatelessWidget {
  const _GlassNavigationAction({
    required this.onPressed,
    required this.label,
    required this.icon,
  });

  final VoidCallback onPressed;
  final String label;
  final IconData icon;

  @override
  Widget build(BuildContext context) => DecoratedBox(
    decoration: AppGlassNavigationTokens.actionShadowFor(context),
    child: DecoratedBox(
      position: .foreground,
      decoration: AppGlassNavigationTokens.actionOutlineFor(context),
      child: GlassButton(
        onPressed: onPressed,
        semanticLabel: label,
        padding: .zero,
        minSize: const .square(AppGlassNavigationTokens.actionSize),
        child: Icon(
          icon,
          size: AppGlassNavigationTokens.actionIconSize,
          color: AppGlassNavigationTokens.actionForegroundFor(context),
        ),
      ),
    ),
  );
}

class _GlassNavigationItem<T extends Enum> extends StatelessWidget {
  const _GlassNavigationItem({
    super.key,
    required this.item,
    required this.selected,
    required this.highlighted,
    required this.onTap,
  });

  final AppNavigationItem<T> item;
  final bool selected;
  final bool highlighted;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Tooltip(
    message: item.label,
    // Long-press tooltip recognition would cancel a held drag on touch.
    triggerMode: .manual,
    excludeFromSemantics: true,
    child: Semantics(
      container: true,
      excludeSemantics: true,
      role: .tab,
      selected: selected,
      label: item.label,
      onTap: onTap,
      // The bar owns pointer input; InkWell retains keyboard activation.
      child: IgnorePointer(
        child: InkWell(
          onTap: onTap,
          borderRadius: .circular(
            AppGlassNavigationTokens.heightFor(context) / 2,
          ),
          splashFactory: NoSplash.splashFactory,
          highlightColor: AppColors.transparent,
          child: SizedBox.expand(
            child: Padding(
              padding: AppGlassNavigationTokens.itemPadding,
              child: Column(
                mainAxisAlignment: .center,
                children: [
                  AnimatedSwitcher(
                    duration: AppGlassNavigationTokens.reduceMotionFor(context)
                        ? Duration.zero
                        : AppGlassNavigationTokens.iconTransitionDuration,
                    child: Icon(
                      highlighted ? item.selectedIcon : item.icon,
                      key: ValueKey(highlighted),
                      size: AppGlassNavigationTokens.iconSize,
                      color: AppGlassNavigationTokens.foregroundFor(context),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  SizedBox(
                    width: double.infinity,
                    child: FittedBox(
                      fit: .scaleDown,
                      child: Text(
                        item.label,
                        textAlign: .center,
                        maxLines: 1,
                        softWrap: false,
                        style: AppGlassNavigationTokens.labelStyleFor(
                          context,
                          selected: highlighted,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    ),
  );
}

/// Shared hit geometry for the unequal tab and central-action widths.
class _NavigationGeometry {
  const _NavigationGeometry({
    required this.width,
    required this.height,
    required this.itemCount,
    required this.direction,
  });

  final double width;
  final double height;
  final int itemCount;
  final TextDirection direction;

  int get center => itemCount ~/ 2;

  double get actionWidth => AppGlassNavigationTokens.actionSlotWidth;

  double get slotWidth => (width - actionWidth) / itemCount;

  double logicalX(Offset position) =>
      direction == .rtl ? width - position.dx : position.dx;

  bool contains(Offset position) =>
      (Offset.zero & Size(width, height)).contains(position);

  int slotAt(double x) {
    final actionStart = center * slotWidth;
    if (x < actionStart) {
      return (x / slotWidth).floor().clamp(0, center - 1);
    }
    if (x < actionStart + actionWidth) {
      return center;
    }
    return ((x - actionWidth) / slotWidth).floor().clamp(
          center,
          itemCount - 1,
        ) +
        1;
  }

  double startFor(int slot) {
    if (slot < center) {
      return slot * slotWidth;
    }
    if (slot == center) {
      return center * slotWidth +
          (actionWidth - AppGlassNavigationTokens.actionSize) / 2;
    }
    return (slot - 1) * slotWidth + actionWidth;
  }

  double dropWidthFor(int slot) =>
      slot == center ? AppGlassNavigationTokens.actionSize : slotWidth;
}

class _GlassNavigationContents<T extends Enum> extends StatelessWidget {
  const _GlassNavigationContents({
    required this.constraints,
    required this.items,
    required this.selected,
    required this.pressedSlot,
    required this.actionLabel,
    required this.actionIcon,
    required this.actionKey,
    required this.dropPosition,
    required this.onPointerDown,
    required this.onPointerMove,
    required this.onPointerUp,
    required this.onPointerCancel,
    required this.onAction,
    required this.onSelected,
  });

  final BoxConstraints constraints;
  final List<AppNavigationItem<T>> items;

  final T selected;
  final int? pressedSlot;

  final String actionLabel;
  final IconData actionIcon;
  final Key? actionKey;

  final ValueListenable<({double start, bool tracking})?> dropPosition;
  final void Function(PointerDownEvent event, _NavigationGeometry geometry)
  onPointerDown;

  final void Function(PointerMoveEvent event, _NavigationGeometry geometry)
  onPointerMove;

  final void Function(PointerUpEvent event, _NavigationGeometry geometry)
  onPointerUp;

  final ValueChanged<PointerCancelEvent> onPointerCancel;
  final VoidCallback onAction;

  final ValueChanged<T> onSelected;

  @override
  Widget build(BuildContext context) {
    final geometry = _NavigationGeometry(
      width: constraints.maxWidth,
      height: constraints.maxHeight,
      itemCount: items.length,
      direction: Directionality.of(context),
    );
    final center = geometry.center;
    final slotCount = items.length + 1;
    final actionWidth = geometry.actionWidth;
    final slotWidth = geometry.slotWidth;
    final selectedIndex = items.indexWhere((item) => item.value == selected);
    final selectedSlot = selectedIndex < center
        ? selectedIndex
        : selectedIndex + 1;
    final selectionStart = geometry.startFor(selectedSlot);
    final dropSlot = pressedSlot ?? selectedSlot;
    final actionPressed = dropSlot == center;
    return Listener(
      behavior: .opaque,
      onPointerDown: (event) => onPointerDown(event, geometry),
      onPointerMove: (event) => onPointerMove(event, geometry),
      onPointerUp: (event) => onPointerUp(event, geometry),
      onPointerCancel: onPointerCancel,
      child: Stack(
        clipBehavior: .none,
        children: [
          if (selectedIndex >= 0)
            ValueListenableBuilder<({double start, bool tracking})?>(
              valueListenable: dropPosition,
              builder: (context, position, child) =>
                  FloatingNavigationSelection(
                    start: position?.start ?? selectionStart,
                    tracking: position?.tracking ?? false,
                    width: slotWidth,
                    availableWidth: constraints.maxWidth,
                    height: constraints.maxHeight,
                    visible:
                        pressedSlot == null ||
                        AppGlassNavigationTokens.reduceMotionFor(context),
                  ),
            ),
          RepaintBoundary(
            child: Row(
              children: List<Widget>.generate(slotCount, (slot) {
                if (slot == center) {
                  return SizedBox(
                    width: actionWidth,
                    child: Center(
                      child: Tooltip(
                        message: actionLabel,
                        triggerMode: .manual,
                        excludeFromSemantics: true,
                        child: SizedBox.square(
                          key: actionKey,
                          dimension: AppGlassNavigationTokens.actionSize,
                          child: Semantics(
                            button: true,
                            label: actionLabel,
                            onTap: onAction,
                            excludeSemantics: true,
                            child: IgnorePointer(
                              child: _GlassNavigationAction(
                                onPressed: onAction,
                                icon: actionIcon,
                                label: actionLabel,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  );
                }
                final index = slot < center ? slot : slot - 1;
                final item = items[index];
                return Expanded(
                  child: _GlassNavigationItem<T>(
                    key: item.targetKey,
                    item: item,
                    selected: item.value == selected,
                    highlighted: pressedSlot == null
                        ? item.value == selected
                        : slot == pressedSlot,
                    onTap: () => onSelected(item.value),
                  ),
                );
              }, growable: false),
            ),
          ),
          if (selectedIndex >= 0)
            Positioned.fill(
              left: -AppGlassNavigationTokens.dropMargin,
              right: -AppGlassNavigationTokens.dropMargin,
              top: -AppGlassNavigationTokens.dropMargin,
              bottom: -AppGlassNavigationTokens.dropMargin,
              child: ValueListenableBuilder<({double start, bool tracking})?>(
                valueListenable: dropPosition,
                builder: (context, position, child) => NavigationGlassDrop(
                  start: position?.start ?? geometry.startFor(dropSlot),
                  width: actionPressed
                      ? AppGlassNavigationTokens.actionSize
                      : slotWidth,
                  height: actionPressed
                      ? AppGlassNavigationTokens.actionSize
                      : constraints.maxHeight,
                  stageHeight:
                      constraints.maxHeight +
                      AppGlassNavigationTokens.dropMargin * 2,
                  stageWidth:
                      constraints.maxWidth +
                      AppGlassNavigationTokens.dropMargin * 2,
                  pressed: pressedSlot != null,
                  tracking: position?.tracking ?? false,
                ),
              ),
            ),
        ],
      ),
    );
  }
}
