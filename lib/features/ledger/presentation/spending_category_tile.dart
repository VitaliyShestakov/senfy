import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../shared/formatting/formatters.dart';
import '../../../shared/localization.dart';
import '../../../shared/theme/app_tokens.dart';
import '../../../shared/theme/app_typography.dart';
import '../../../shared/ui_kit/app_widgets.dart';
import '../domain/ledger.dart';
import '../domain/reports.dart';
import 'category_visuals.dart';
import 'ledger_widgets.dart';

class SpendingCategoryTile extends StatelessWidget {
  const SpendingCategoryTile({
    super.key,
    required this.share,
    required this.ledger,
    required this.last,
    required this.onTap,
  });

  final SpendingShare share;
  final Ledger ledger;
  final bool last;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final category = ledger.category(share.categoryId);
    final amount = ledger.currency.format(share.amount, context.localeName);
    final amountStyle = AppTypography.amountStyleFor(context);
    final percent = NumberFormat.decimalPercentPattern(
      locale: context.localeName,
      decimalDigits: 1,
    ).format(share.percentage / 100);
    return InkWell(
      onTap: onTap,
      borderRadius: .vertical(
        bottom: last ? const .circular(AppRadii.card) : .zero,
      ),
      child: Padding(
        padding: const .symmetric(
          horizontal: AppSpacing.lg,
          vertical: AppSpacing.md,
        ),
        child: LayoutBuilder(
          builder: (context, constraints) {
            final measure = TextPainter(
              text: TextSpan(text: amount, style: amountStyle),
              textDirection: Directionality.of(context),
              textScaler: context.textScaler,
              maxLines: 1,
            )..layout();
            final amountBelow = measure.width > constraints.maxWidth * .4;
            measure.dispose();
            return Row(
              children: [
                CategoryAvatar(category),
                const SizedBox(width: AppSpacing.lg),
                Expanded(
                  child: Column(
                    crossAxisAlignment: .start,
                    children: [
                      Text(
                        category.label(context.l10n),
                        style: context.textTheme.bodyLarge?.copyWith(
                          fontWeight: .w600,
                        ),
                      ),
                      if (amountBelow) ...[
                        const SizedBox(height: AppSpacing.xs),
                        AppMoneyText(amount, style: amountStyle),
                      ],
                      const SizedBox(height: AppSpacing.xs),
                      Text(percent, style: context.textTheme.bodySmall),
                    ],
                  ),
                ),
                if (!amountBelow) ...[
                  const SizedBox(width: AppSpacing.md),
                  AppMoneyText(amount, style: amountStyle),
                ],
                const SizedBox(width: AppSpacing.sm),
                const Icon(Icons.chevron_right_rounded, size: 20),
              ],
            );
          },
        ),
      ),
    );
  }
}
