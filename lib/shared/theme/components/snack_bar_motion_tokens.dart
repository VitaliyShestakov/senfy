import 'package:material_ui/material_ui.dart';

abstract final class AppSnackBarMotion {
  static const style = AnimationStyle(
    duration: Duration(milliseconds: 360),
    reverseDuration: Duration(milliseconds: 240),
  );
  static const curve = Curves.easeOutCubic;
  static const reverseCurve = Curves.easeInCubic;
  static const offset = Offset(0, .15);

  static bool reduceMotionFor(BuildContext context) =>
      MediaQuery.disableAnimationsOf(context) ||
      MediaQuery.accessibleNavigationOf(context);
}
