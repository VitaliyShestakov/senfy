import 'package:material_ui/material_ui.dart';

class AppPreferenceOption<T extends Enum> {
  const AppPreferenceOption({
    required this.value,
    required this.title,
    required this.leading,
    this.searchText = '',
  });

  final T value;
  final String title;
  final Widget leading;
  final String searchText;
}
