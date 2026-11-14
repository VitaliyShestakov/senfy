import 'package:material_ui/material_ui.dart';
import 'package:senfy/shared/extensions/build_context_extensions.dart';
import 'package:senfy/shared/ui_kit/buttons/premium_glass_button.dart';

class AppPremiumBadge extends StatelessWidget {
  const AppPremiumBadge({
    super.key,
    required this.isActive,
    required this.onPressed,
  });

  final bool isActive;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final hint = isActive
        ? context.l10n.premiumActive
        : context.l10n.explorePremium;
    final badge = AppPremiumGlassButton(
      variant: .badge,
      label: isActive
          ? context.l10n.proBadgeLabel
          : context.l10n.premiumBadgeLabel,
      semanticLabel: hint,
      icon: Icons.diamond_outlined,
      trailingIcon: null,
      onPressed: isActive ? null : onPressed,
    );
    return isActive
        ? badge
        : Tooltip(message: hint, excludeFromSemantics: true, child: badge);
  }
}
