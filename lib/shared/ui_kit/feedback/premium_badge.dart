import 'package:cashify/shared/extensions/build_context_extensions.dart';
import 'package:cashify/shared/ui_kit/buttons/premium_glass_button.dart';
import 'package:flutter/material.dart';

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
    return Tooltip(
      message: hint,
      excludeFromSemantics: true,
      child: AppPremiumGlassButton(
        variant: .badge,
        label: isActive
            ? context.l10n.proBadgeLabel
            : context.l10n.premiumBadgeLabel,
        semanticLabel: hint,
        icon: Icons.diamond_outlined,
        trailingIcon: null,
        onPressed: onPressed,
      ),
    );
  }
}
