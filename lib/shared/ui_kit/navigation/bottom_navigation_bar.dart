import 'package:material_ui/material_ui.dart';
import 'package:senfy/shared/ui_kit/navigation/bottom_navigation_style.dart';
import 'package:senfy/shared/ui_kit/navigation/classic_bottom_navigation_bar.dart';
import 'package:senfy/shared/ui_kit/navigation/liquid_glass_bottom_navigation_bar.dart';
import 'package:senfy/shared/ui_kit/navigation/navigation_item.dart';

export 'package:senfy/shared/ui_kit/navigation/bottom_navigation_style.dart';
export 'package:senfy/shared/ui_kit/navigation/navigation_item.dart';

/// An even number of destinations with a separate action in the center.
class AppBottomNavigationBar<T extends Enum> extends StatelessWidget {
  const AppBottomNavigationBar({
    super.key,
    required this.items,
    required this.selected,
    required this.onSelected,
    required this.actionLabel,
    required this.onAction,
    this.style = AppBottomNavigationStyle.current,
    this.actionKey,
    this.actionIcon = Icons.add_rounded,
  });

  final List<AppNavigationItem<T>> items;
  final T selected;
  final ValueChanged<T> onSelected;
  final String actionLabel;
  final VoidCallback onAction;
  final AppBottomNavigationStyle style;
  final Key? actionKey;
  final IconData actionIcon;

  @override
  Widget build(BuildContext context) => switch (style) {
    .liquidGlass => LiquidGlassBottomNavigationBar<T>(
      items: items,
      selected: selected,
      onSelected: onSelected,
      actionLabel: actionLabel,
      onAction: onAction,
      actionKey: actionKey,
      actionIcon: actionIcon,
    ),
    .classic => ClassicBottomNavigationBar<T>(
      items: items,
      selected: selected,
      onSelected: onSelected,
      actionLabel: actionLabel,
      onAction: onAction,
      actionKey: actionKey,
      actionIcon: actionIcon,
    ),
  };
}
