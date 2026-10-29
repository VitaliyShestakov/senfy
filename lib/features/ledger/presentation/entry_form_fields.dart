import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../shared/localization.dart';
import '../../../shared/theme/app_tokens.dart';
import '../../../shared/theme/entry_editor_tokens.dart';
import '../domain/ledger.dart';

class EntryTypeSelector extends StatelessWidget {
  const EntryTypeSelector({
    super.key,
    required this.type,
    required this.enabled,
    required this.onSelected,
  });

  final EntryType type;
  final bool enabled;
  final ValueChanged<EntryType> onSelected;

  @override
  Widget build(BuildContext context) => Row(
    children: List<Widget>.generate(3, (index) {
      if (index == 1) {
        return const SizedBox(width: AppSpacing.sm);
      }
      final item = index == 0 ? EntryType.expense : EntryType.income;
      final selected = type == item;
      final color = item == .expense
          ? context.colors.expense
          : context.colors.income;
      return Expanded(
        child: Semantics(
          selected: selected,
          inMutuallyExclusiveGroup: true,
          child: Material(
            color: selected
                ? Color.alphaBlend(
                    color.withValues(alpha: .08),
                    context.colorScheme.surface,
                  )
                : context.colorScheme.surfaceContainerLow,
            shape: RoundedRectangleBorder(
              borderRadius: .circular(AppRadii.control),
              side: BorderSide(
                color: selected
                    ? color.withValues(alpha: .4)
                    : context.colorScheme.outlineVariant,
              ),
            ),
            clipBehavior: .antiAlias,
            child: InkWell(
              onTap: enabled ? () => onSelected(item) : null,
              child: Padding(
                padding: const .symmetric(
                  horizontal: AppSpacing.sm,
                  vertical: AppSpacing.md,
                ),
                child: Row(
                  mainAxisAlignment: .center,
                  children: [
                    Icon(
                      item == .expense
                          ? Icons.north_east_rounded
                          : Icons.south_west_rounded,
                      color: color,
                      size: 20,
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    Flexible(
                      child: Text(
                        item == .expense
                            ? context.l10n.expense
                            : context.l10n.income,
                        textAlign: .center,
                        style: context.textTheme.titleSmall?.copyWith(
                          color: selected ? color : null,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      );
    }, growable: false),
  );
}

class EntryAmountField extends StatelessWidget {
  const EntryAmountField({
    super.key,
    required this.amount,
    required this.currency,
    required this.enabled,
    required this.onTap,
    this.error,
  });

  final String amount;
  final Currency currency;
  final bool enabled;
  final VoidCallback onTap;
  final String? error;

  @override
  Widget build(BuildContext context) {
    final formatter = NumberFormat.decimalPattern(context.localeName);
    final parts = amount.replaceAll(',', '.').split('.');
    final whole = int.tryParse(parts.first) ?? 0;
    final value =
        '${formatter.format(whole)}'
        '${parts.length == 2 ? '${formatter.symbols.DECIMAL_SEP}${parts.last}' : ''}';
    return Semantics(
      textField: true,
      label: context.l10n.amount,
      value: '$value ${currency.code}',
      enabled: enabled,
      onTap: enabled ? onTap : null,
      child: Material(
        color: context.colorScheme.surfaceContainerLow,
        shape: RoundedRectangleBorder(
          borderRadius: .circular(AppRadii.card),
          side: BorderSide(
            color: error == null
                ? context.colorScheme.outlineVariant
                : context.colorScheme.error,
          ),
        ),
        clipBehavior: .antiAlias,
        child: InkWell(
          excludeFromSemantics: true,
          onTap: enabled ? onTap : null,
          child: Padding(
            padding: const .all(AppSpacing.lg),
            child: Column(
              crossAxisAlignment: .stretch,
              children: [
                ExcludeSemantics(
                  child: Text(
                    context.l10n.amount,
                    style: context.textTheme.bodySmall,
                  ),
                ),
                const SizedBox(height: AppSpacing.xs),
                ExcludeSemantics(
                  child: Row(
                    children: [
                      Expanded(
                        child: SizedBox(
                          height: AppEntryEditorTokens.amountHeightFor(context),
                          child: FittedBox(
                            fit: .scaleDown,
                            alignment: AlignmentDirectional.centerStart,
                            child: Text(
                              value,
                              textDirection: .ltr,
                              style: AppEntryEditorTokens.amountFor(context),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: AppSpacing.md),
                      Tooltip(
                        message: currency.code,
                        child: Container(
                          constraints: const BoxConstraints(minWidth: 44),
                          padding: const .all(AppSpacing.md),
                          decoration: BoxDecoration(
                            color: context.colorScheme.surfaceContainerHigh,
                            borderRadius: .circular(AppRadii.control),
                          ),
                          child: Text(
                            currency.symbol,
                            textAlign: .center,
                            style: context.textTheme.titleMedium,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                if (error != null) ...[
                  const SizedBox(height: AppSpacing.xs),
                  Semantics(
                    liveRegion: true,
                    child: Text(
                      error!,
                      style: context.textTheme.bodySmall?.copyWith(
                        color: context.colorScheme.error,
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
