import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:senfy/core/money.dart';
import 'package:senfy/shared/extensions/build_context_extensions.dart';
import 'package:senfy/shared/formatting/formatters.dart';
import 'package:senfy/shared/theme/components/amount_input_tokens.dart';
import 'package:senfy/shared/theme/foundations/app_tokens.dart';

export 'package:senfy/shared/theme/components/amount_input_tokens.dart'
    show AppAmountInputPresentation;

class AppAmountInputField extends StatelessWidget {
  const AppAmountInputField({
    super.key,
    required this.amount,
    required this.currency,
    required this.enabled,
    required this.onTap,
    required this.label,
    this.presentation = .filled,
    this.error,
  });

  final String amount;
  final Currency currency;
  final bool enabled;
  final VoidCallback onTap;
  final String label;
  final AppAmountInputPresentation presentation;
  final String? error;

  @override
  Widget build(BuildContext context) {
    final formatter = NumberFormat.decimalPattern(context.localeName);
    final parts = amount.replaceAll(',', '.').split('.');
    final whole = int.tryParse(parts.first) ?? 0;
    final fraction = parts.length == 2
        ? '${formatter.symbols.DECIMAL_SEP}'
              '${formatter.localizeDigits(parts.last)}'
        : '';
    final value = '${formatter.format(whole)}$fraction';
    return Semantics(
      textField: true,
      label: label,
      value: '$value ${currency.code}',
      enabled: enabled,
      onTap: enabled ? onTap : null,
      child: Material(
        color: AppAmountInputTokens.backgroundFor(context, presentation),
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
                  child: Text(label, style: context.textTheme.bodySmall),
                ),
                const SizedBox(height: AppSpacing.xs),
                ExcludeSemantics(
                  child: Row(
                    children: [
                      Expanded(
                        child: SizedBox(
                          height: AppAmountInputTokens.heightFor(context),
                          child: FittedBox(
                            fit: .scaleDown,
                            alignment: AlignmentDirectional.centerStart,
                            child: Text(
                              value,
                              textDirection: .ltr,
                              style: AppAmountInputTokens.amountFor(context),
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
                          decoration:
                              AppAmountInputTokens.currencyDecorationFor(
                                context,
                                presentation,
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
