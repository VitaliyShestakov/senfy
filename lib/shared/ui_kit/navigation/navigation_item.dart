import 'package:material_ui/material_ui.dart';

class AppNavigationItem<T extends Enum> {
  const AppNavigationItem({
    required this.value,
    required this.icon,
    required this.selectedIcon,
    required this.label,
    this.targetKey,
  });

  final T value;
  final IconData icon;
  final IconData selectedIcon;
  final String label;
  final Key? targetKey;
}
