import 'package:flutter/material.dart';

import '../../../shared/localization.dart';
import '../../../shared/theme/app_tokens.dart';
import '../../../shared/theme/premium_glass_tokens.dart';
import '../../../shared/ui_kit/embedded_list.dart';
import '../../../shared/ui_kit/premium_glass_button.dart';
import '../../../shared/ui_kit/premium_panel.dart';
import '../../../shared/ui_kit/premium_spark.dart';

class AnalyticsPremiumPreview extends StatelessWidget {
  const AnalyticsPremiumPreview({super.key, required this.onExplore});

  final VoidCallback onExplore;

  @override
  Widget build(BuildContext context) => AppPremiumPanel(
    child: Column(
      crossAxisAlignment: .stretch,
      children: [
        Row(
          children: [
            AppPremiumSpark(
              color: AppPremiumGlassTokens.goldFor(context),
              size: AppPremiumGlassTokens.iconSizeFor(.badge),
            ),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: Text(
                context.l10n.cashifyPremium,
                style: AppPremiumGlassTokens.eyebrowFor(context),
              ),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.md),
        Text(
          context.l10n.analyticsPremiumTitle,
          style: AppPremiumGlassTokens.titleFor(context),
        ),
        const SizedBox(height: AppSpacing.lg),
        AppEmbeddedList<({IconData icon, String title})>(
          items: <({IconData icon, String title})>[
            (
              icon: Icons.compare_arrows_rounded,
              title: context.l10n.analyticsComparisonTitle,
            ),
            (
              icon: Icons.trending_up_rounded,
              title: context.l10n.analyticsTrendsTitle,
            ),
            (
              icon: Icons.pie_chart_outline_rounded,
              title: context.l10n.categoryBudgets,
            ),
            (
              icon: Icons.layers_outlined,
              title: context.l10n.premiumCategoriesShortTitle,
            ),
            (icon: Icons.block_rounded, title: context.l10n.premiumAdFreeTitle),
          ],
          separatorBuilder: (context, index) =>
              Divider(color: AppPremiumGlassTokens.dividerFor(context)),
          itemBuilder: (context, feature) => Padding(
            padding: const .symmetric(vertical: AppSpacing.md),
            child: Row(
              children: [
                ExcludeSemantics(
                  child: Icon(
                    feature.icon,
                    size: AppPremiumGlassTokens.featureIconSize,
                    color: AppPremiumGlassTokens.goldFor(context),
                  ),
                ),
                const SizedBox(width: AppSpacing.md),
                Expanded(
                  child: Text(
                    feature.title,
                    style: AppPremiumGlassTokens.featureFor(context),
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.lg),
        AppPremiumGlassButton(
          onPressed: onExplore,
          label: context.l10n.explorePremium,
          trailingIcon: Icons.arrow_forward_rounded,
        ),
      ],
    ),
  );
}
