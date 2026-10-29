import 'package:flutter/material.dart';

import '../localization.dart';
import '../theme/app_tokens.dart';
import 'app_widgets.dart';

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
    final foreground = context.isDark
        ? context.colors.premium
        : AppColors.premiumForeground;

    return Tooltip(
      message: isActive
          ? context.l10n.premiumActive
          : context.l10n.explorePremium,
      child: AppCard(
        padding: .zero,
        border: BorderSide(color: context.colors.premium),
        shadows: AppShadows.premiumGlow(context.colors.premium),
        child: InkWell(
          borderRadius: .circular(AppRadii.card),
          onTap: onPressed,
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 48),
            child: Padding(
              padding: const .symmetric(horizontal: AppSpacing.md),
              child: Row(
                mainAxisSize: .min,
                children: [
                  Icon(
                    Icons.auto_awesome_rounded,
                    color: foreground,
                    size: 20,
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  Text(
                    isActive
                        ? context.l10n.proBadgeLabel
                        : context.l10n.premiumBadgeLabel,
                    style: context.textTheme.labelLarge?.copyWith(
                      color: foreground,
                      fontWeight: .w600,
                      letterSpacing: isActive ? 1 : .1,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
