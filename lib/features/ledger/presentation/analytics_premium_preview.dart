import 'package:flutter/material.dart';

import '../../../shared/localization.dart';
import '../../../shared/theme/app_tokens.dart';
import '../../../shared/theme/premium_glass_tokens.dart';
import '../../../shared/ui_kit/app_widgets.dart';
import '../../../shared/ui_kit/embedded_list.dart';
import '../../../shared/ui_kit/premium_glass_button.dart';

class AnalyticsPremiumPreview extends StatelessWidget {
  const AnalyticsPremiumPreview({super.key, required this.onExplore});

  final VoidCallback onExplore;

  @override
  Widget build(BuildContext context) => AppCard(
    border: BorderSide(color: context.colors.premiumOutline),
    shadows: AppShadows.premium(context.colors.premiumShadow),
    child: Column(
      crossAxisAlignment: .stretch,
      children: [
        Row(
          children: [
            AppTintedIcon(
              icon: Icons.auto_awesome_rounded,
              color: context.colors.premium,
              size: 32,
            ),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: Text(
                context.l10n.cashifyPremium,
                style: context.textTheme.titleMedium,
              ),
            ),
            Icon(
              Icons.lock_outline_rounded,
              size: 18,
              color: context.colorScheme.onSurfaceVariant,
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.xl),
        Text(
          context.l10n.analyticsPremiumTitle,
          style: context.textTheme.headlineSmall?.copyWith(fontWeight: .w500),
        ),
        const SizedBox(height: AppSpacing.sm),
        Text(
          context.l10n.analyticsPremiumDescription,
          style: context.textTheme.bodyMedium?.copyWith(
            color: context.colorScheme.onSurfaceVariant,
          ),
        ),
        const SizedBox(height: AppSpacing.xl),
        AppEmbeddedList(
          items: <({IconData icon, String title, String description})>[
            (
              icon: Icons.compare_arrows_rounded,
              title: context.l10n.analyticsComparisonTitle,
              description: context.l10n.analyticsComparisonDescription,
            ),
            (
              icon: Icons.bar_chart_rounded,
              title: context.l10n.analyticsTrendsTitle,
              description: context.l10n.analyticsTrendsDescription,
            ),
            (
              icon: Icons.pie_chart_outline_rounded,
              title: context.l10n.categoryBudgets,
              description: context.l10n.setMonthlyCategoryLimitsSeeWhatS,
            ),
            (
              icon: Icons.category_outlined,
              title: context.l10n.premiumUnlimitedCategoriesTitle,
              description: context.l10n.premiumUnlimitedCategoriesDescription,
            ),
            (
              icon: Icons.block_rounded,
              title: context.l10n.premiumAdFreeTitle,
              description: context.l10n.premiumAdFreeDescription,
            ),
          ],
          itemBuilder: (context, feature) => Padding(
            padding: const .only(bottom: AppSpacing.lg),
            child: Row(
              crossAxisAlignment: .start,
              children: [
                Padding(
                  padding: const .only(top: 2),
                  child: Icon(
                    feature.icon,
                    size: 22,
                    color: AppPremiumGlassTokens.foregroundFor(context),
                  ),
                ),
                const SizedBox(width: AppSpacing.md),
                Expanded(
                  child: Column(
                    crossAxisAlignment: .start,
                    children: [
                      Text(feature.title, style: context.textTheme.titleSmall),
                      const SizedBox(height: AppSpacing.xs),
                      Text(
                        feature.description,
                        style: context.textTheme.bodySmall,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.xs),
        AppPremiumGlassButton(
          onPressed: onExplore,
          label: context.l10n.explorePremium,
        ),
      ],
    ),
  );
}
