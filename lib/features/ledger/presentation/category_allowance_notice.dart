import 'package:flutter/material.dart';

import '../../../shared/localization.dart';
import '../../../shared/theme/app_tokens.dart';
import '../../../shared/ui_kit/app_widgets.dart';
import '../../subscription/domain/subscription.dart';

class CategoryAllowanceNotice extends StatelessWidget {
  const CategoryAllowanceNotice({
    super.key,
    required this.used,
    required this.isPremium,
  });

  final int used;
  final bool isPremium;

  @override
  Widget build(BuildContext context) {
    const limit = PremiumAccessPolicy.freeCustomCategoryLimit;
    final reached = !isPremium && used >= limit;
    return AppCard(
      padding: const .all(AppSpacing.lg),
      border: BorderSide(
        color: reached
            ? context.colors.premiumOutline
            : context.colorScheme.outlineVariant,
      ),
      child: Column(
        crossAxisAlignment: .stretch,
        children: [
          Row(
            crossAxisAlignment: .start,
            children: [
              ExcludeSemantics(
                child: Icon(
                  isPremium ? Icons.diamond_outlined : Icons.category_outlined,
                  color: isPremium || reached
                      ? context.colors.premium
                      : context.colorScheme.onSurfaceVariant,
                  size: AppSizes.icon,
                ),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: .start,
                  children: [
                    Text(
                      isPremium
                          ? context.l10n.premiumUnlimitedCategoriesTitle
                          : context.l10n.freeCustomCategoryLimitTitle(limit),
                      style: context.textTheme.titleSmall,
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    Text(
                      isPremium
                          ? context.l10n.premiumActive
                          : context.l10n.customCategoryUsage(used, limit),
                      style: context.textTheme.bodySmall?.copyWith(
                        fontWeight: .w600,
                        color: context.colorScheme.onSurface,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          if (!isPremium) ...[
            const SizedBox(height: AppSpacing.sm),
            Text(
              context.l10n.customCategoryLimitDescription,
              style: context.textTheme.bodySmall,
            ),
          ],
        ],
      ),
    );
  }
}
