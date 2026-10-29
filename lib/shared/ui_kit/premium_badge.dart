import 'package:flutter/material.dart';

import '../localization.dart';
import 'premium_glass_button.dart';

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
        icon: isActive ? Icons.verified_rounded : Icons.diamond_outlined,
        trailingIcon: isActive
            ? Icons.check_rounded
            : Icons.chevron_right_rounded,
        onPressed: onPressed,
      ),
    );
  }
}
