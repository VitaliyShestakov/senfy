import 'package:flutter/material.dart';

import '../../../shared/localization.dart';
import '../../../shared/theme/app_tokens.dart';
import '../../../shared/ui_kit/app_widgets.dart';

class SettingsPremiumCard extends StatelessWidget {
  const SettingsPremiumCard({
    super.key,
    required this.isActive,
    required this.onTap,
  });

  final bool isActive;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final foreground = context.colorScheme.onSurface;
    return AppCard(
      border: BorderSide(color: context.colors.premiumOutline),
      shadows: AppShadows.premium(context.colors.premiumShadow),
      padding: .zero,
      child: InkWell(
        borderRadius: .circular(AppRadii.card),
        onTap: onTap,
        child: Padding(
          padding: const .all(AppSpacing.lg),
          child: Row(
            children: [
              AppTintedIcon(
                icon: Icons.workspace_premium_rounded,
                color: context.colors.premium,
                size: 48,
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: .start,
                  children: [
                    Text(
                      context.l10n.cashifyPremium,
                      style: context.textTheme.titleLarge?.copyWith(
                        color: foreground,
                        fontWeight: .w700,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    Text(
                      isActive
                          ? context.l10n.premiumActive
                          : context.l10n.moreInsightIntoYourEveryday,
                      style: context.textTheme.bodyMedium?.copyWith(
                        color: context.colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              Icon(
                Icons.arrow_forward_rounded,
                color: context.colors.premium,
                size: 22,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
