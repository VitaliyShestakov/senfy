import 'package:flutter/widgets.dart';

abstract final class AppListMotion {
  static const duration = Duration(milliseconds: 380);
  static const curve = Curves.easeInOutCubic;
  static const entryOffset = Offset(0, .06);
  static const exitOffset = Offset(.035, 0);
  static const maxAnimatedChanges = 12;

  static bool reduceMotionFor(BuildContext context) =>
      MediaQuery.disableAnimationsOf(context) ||
      MediaQuery.accessibleNavigationOf(context);
}
