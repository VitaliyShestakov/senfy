import 'package:cashify/features/ledger/domain/ledger.dart';
import 'package:cashify/shared/formatting/formatters.dart';
import 'package:cashify/shared/localization.dart';
import 'package:cashify/shared/ui_kit/app_widgets.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import 'category_visuals.dart';

class CategoryAvatar extends StatelessWidget {
  const CategoryAvatar(
    this.category, {
    super.key,
    this.size = 44,
  });

  final Category category;
  final double size;

  @override
  Widget build(BuildContext context) => AppTintedIcon(
    icon: categoryIcons[category.icon] ?? Icons.category_outlined,
    color: Color(category.color),
    size: size,
  );
}

class TransactionTile extends StatelessWidget {
  const TransactionTile({
    super.key,
    required this.entry,
    required this.ledger,
    this.onTap,
    this.compact = false,
  });

  final Transaction entry;
  final Ledger ledger;
  final VoidCallback? onTap;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final category = ledger.category(entry.categoryId);
    final sign = entry.type == .income ? '+' : '−';
    final amount = ledger.currency.format(
      entry.amount,
      context.localeName,
    );
    return ListTile(
      contentPadding: const .symmetric(
        horizontal: 0,
        vertical: 4,
      ),
      onTap: onTap,
      minTileHeight: compact ? 64 : null,
      minVerticalPadding: compact ? 4 : null,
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
        constraints: BoxConstraints(
          maxWidth: context.screenSize.width * .38,
        ),
        child: Text(
          '$sign$amount',
          textAlign: .right,
          style: TextStyle(
            fontWeight: .w700,
            color: entry.type == .income ? context.colors.income : null,
          ),
        ),
      ),
    );
  }
}
