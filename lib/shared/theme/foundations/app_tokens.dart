import 'package:material_ui/material_ui.dart';

abstract final class AppColors {
  static const brand = Color(0xFF238D74);
  static const income = brand;
  static const expense = Color(0xFFD66C62);
  static const warning = Color(0xFFC48F32);
  static const premium = Color(0xFFC09A50);
  static const premiumBackground = Color(0xFFFFE8B6);
  static const premiumForeground = Color(0xFF936813);
  static const premiumOutlineLight = Color(0xFFD9C7A3);
  static const premiumOutlineDark = Color(0xFF756344);
  static const premiumShadowLight = Color(0x26B59962);
  static const premiumShadowDark = Color(0x52000000);
  static const onBrand = Colors.white;
  static const onBrandMuted = Colors.white70;
  static const transparent = Colors.transparent;
  static const backgroundLight = Color(0xFFF1F4F8);
  static const backgroundDark = Color(0xFF11171D);
  static const surfaceLight = Colors.white;
  static const surfaceDark = Color(0xFF1B242D);
  static const inputLight = Color(0xFFF0F3F6);
  static const inputOutlineLight = Color(0xFFCBD5DF);
  static const inputDark = Color(0xFF26313B);
  static const inkLight = Color(0xFF192B35);
  static const inkDark = Color(0xFFE9F0F5);
  static const mutedLight = Color(0xFF647580);
  static const mutedDark = Color(0xFFA2B1BD);
  static const primaryDark = Color(0xFF77D5B9);
}

abstract final class AppShadows {
  static List<BoxShadow> premiumGlow(Color color) => [
    BoxShadow(
      color: color.withValues(alpha: .28),
      blurRadius: 18,
      spreadRadius: 1,
    ),
  ];

  static List<BoxShadow> premium(Color color) => [
    BoxShadow(
      color: color,
      blurRadius: 24,
      spreadRadius: -3,
      offset: const Offset(0, 7),
    ),
  ];
}

abstract final class AppMotion {
  static const AnimationStyle quickSheet = .new(
    duration: Duration(milliseconds: 180),
    reverseDuration: Duration(milliseconds: 140),
  );
}

abstract final class AppSpacing {
  static const xs = 4.0;
  static const sm = 8.0;
  static const md = 12.0;
  static const lg = 16.0;
  static const xl = 20.0;
  static const xxl = 24.0;
  static const section = 32.0;
  static const page = EdgeInsets.fromLTRB(xl, xxl, xl, section);
}

abstract final class AppRadii {
  static const control = 14.0;
  static const card = 20.0;
  static const badge = 14.0;
}

abstract final class AppSizes {
  static const contentWidth = 840.0;
  static const sheetWidth = 640.0;
  static const icon = 24.0;
  static const listItemHeight = 64.0;
  static const listLeadingSize = 44.0;
}

@immutable
class AppSemanticColors extends ThemeExtension<AppSemanticColors> {
  const AppSemanticColors({
    required this.income,
    required this.expense,
    required this.warning,
    required this.premium,
    required this.premiumOutline,
    required this.premiumShadow,
  });

  final Color income;
  final Color expense;
  final Color warning;
  final Color premium;
  final Color premiumOutline;
  final Color premiumShadow;

  @override
  AppSemanticColors copyWith({
    Color? income,
    Color? expense,
    Color? warning,
    Color? premium,
    Color? premiumOutline,
    Color? premiumShadow,
  }) => .new(
    income: income ?? this.income,
    expense: expense ?? this.expense,
    warning: warning ?? this.warning,
    premium: premium ?? this.premium,
    premiumOutline: premiumOutline ?? this.premiumOutline,
    premiumShadow: premiumShadow ?? this.premiumShadow,
  );

  @override
  AppSemanticColors lerp(covariant AppSemanticColors? other, double t) =>
      other == null
      ? this
      : AppSemanticColors(
          income: Color.lerp(income, other.income, t)!,
          expense: Color.lerp(expense, other.expense, t)!,
          warning: Color.lerp(warning, other.warning, t)!,
          premium: Color.lerp(premium, other.premium, t)!,
          premiumOutline: Color.lerp(premiumOutline, other.premiumOutline, t)!,
          premiumShadow: Color.lerp(premiumShadow, other.premiumShadow, t)!,
        );
}
