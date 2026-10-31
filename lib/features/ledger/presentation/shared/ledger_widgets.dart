import 'package:cashify/features/ledger/domain/ledger.dart';
import 'package:cashify/features/ledger/presentation/shared/category_visuals.dart';
import 'package:cashify/shared/extensions/build_context_extensions.dart';
import 'package:cashify/shared/formatting/formatters.dart';
import 'package:cashify/shared/theme/foundations/app_tokens.dart';
import 'package:cashify/shared/theme/foundations/app_typography.dart';
import 'package:cashify/shared/ui_kit/layout/app_money_text.dart';
import 'package:cashify/shared/ui_kit/layout/tinted_icon.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class CategoryAvatar extends StatelessWidget {
  const CategoryAvatar(
    this.category, {
    super.key,
    this.size = AppSizes.listLeadingSize,
    this.iconSize,
  });

  final Category category;
  final double size;
  final double? iconSize;

  @override
  Widget build(BuildContext context) => AppTintedIcon(
    icon: categoryIcons[category.icon] ?? Icons.category_outlined,
    color: Color(category.color),
    size: size,
    iconSize: iconSize,
  );
}

class TransactionTile extends StatelessWidget {
  const TransactionTile({
    super.key,
    required this.entry,
    required this.ledger,
    this.onTap,
    this.verticalPadding = 0,
  });

  final Transaction entry;
  final Ledger ledger;
  final VoidCallback? onTap;
  final double verticalPadding;

  @override
  Widget build(BuildContext context) {
    final category = ledger.category(entry.categoryId);
    final sign = entry.type == .income ? '+' : '−';
    final amount = ledger.currency.format(entry.amount, context.localeName);
    return ListTile(
      contentPadding: .symmetric(
        horizontal: AppSpacing.lg,
        vertical: verticalPadding,
      ),
      onTap: onTap,
      minTileHeight: AppSizes.listItemHeight,
      minVerticalPadding: AppSpacing.xs,
      horizontalTitleGap: AppSpacing.lg,
      leading: CategoryAvatar(category),
      title: Text(
        category.label(context.l10n),
        style: const TextStyle(fontWeight: .w600),
      ),
      subtitle: Text(
        entry.note.isEmpty
            ? DateFormat.MMMd(context.localeName).format(parseDate(entry.date))
            : entry.note,
        maxLines: 1,
        overflow: .ellipsis,
      ),
      trailing: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: context.screenSize.width * .38),
        child: AppMoneyText(
          '$sign$amount',
          textAlign: .right,
          style: AppTypography.amountStyleFor(context).copyWith(
            color: entry.type == .income
                ? context.colors.income
                : context.colorScheme.onSurface,
          ),
        ),
      ),
    );
  }
}
