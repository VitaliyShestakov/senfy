import 'package:flutter/widgets.dart';

abstract final class AppCategoryFilterSheetTokens {
  static const initialFraction = .72;
  static const minimumFraction = .35;
  static const minimumHeight = 200.0;
  static const headerHeight = 48.0;
  static const closeDistance = 64.0;
  static const flingVelocity = 700.0;
  static const extentTolerance = .001;
  static const snapDuration = Duration(milliseconds: 240);
  static const snapCurve = Curves.easeOutCubic;

  static bool reduceMotionFor(BuildContext context) =>
      MediaQuery.disableAnimationsOf(context) ||
      MediaQuery.accessibleNavigationOf(context);
}
