import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:senfy/core/amount_input.dart';
import 'package:senfy/core/money.dart';
import 'package:senfy/shared/extensions/build_context_extensions.dart';
import 'package:senfy/shared/theme/components/exchange_rate_tokens.dart';
import 'package:senfy/shared/theme/foundations/app_tokens.dart';
import 'package:senfy/shared/theme/foundations/neutral_surface_theme.dart';
import 'package:senfy/shared/ui_kit/buttons/app_text_button.dart';
import 'package:senfy/shared/ui_kit/inputs/app_text_field.dart';
import 'package:senfy/shared/ui_kit/inputs/input_decorations.dart';
import 'package:senfy/shared/ui_kit/layout/app_card.dart';
import 'package:senfy/shared/ui_kit/selection/preference_badge.dart';

/// Shows the source unit, target currency and manual rate in one neutral card.
class AppExchangeRateField extends StatelessWidget {
  const AppExchangeRateField({
    super.key,
    required this.source,
    required this.target,
    required this.controller,
    required this.onChanged,
    required this.onTargetPressed,
    this.enabled = true,
  });

  final Currency source;
  final Currency target;
  final TextEditingController controller;
  final ValueChanged<String> onChanged;
  final VoidCallback onTargetPressed;
  final bool enabled;

  @override
  Widget build(BuildContext context) => Theme(
    data: AppNeutralSurfaceTheme.build(context.theme),
    child: _ExchangeRateContent(
      source: source,
      target: target,
      controller: controller,
      onChanged: onChanged,
      onTargetPressed: onTargetPressed,
      enabled: enabled,
    ),
  );
}

class _CurrencyUnit extends StatelessWidget {
  const _CurrencyUnit({required this.currency, this.showUnit = false});

  final Currency currency;
  final bool showUnit;

  @override
  Widget build(BuildContext context) => Row(
    children: [
      ExcludeSemantics(child: AppCurrencyBadge(currency: currency)),
      const SizedBox(width: AppSpacing.md),
      Expanded(
        child: Text(
          showUnit
              ? '${NumberFormat.decimalPattern(context.localeName).format(1)} '
                    '${currency.code}'
              : currency.code,
          style: context.textTheme.titleMedium,
        ),
      ),
    ],
  );
}

class _ExchangeRateContent extends StatelessWidget {
  const _ExchangeRateContent({
    required this.source,
    required this.target,
    required this.controller,
    required this.onChanged,
    required this.onTargetPressed,
    required this.enabled,
  });

  final Currency source;
  final Currency target;

  final TextEditingController controller;
  final ValueChanged<String> onChanged;
  final VoidCallback onTargetPressed;

  final bool enabled;

  @override
  Widget build(BuildContext context) => AppCard(
    child: Column(
      crossAxisAlignment: .stretch,
      children: [
        LayoutBuilder(
          builder: (context, constraints) {
            final stacked =
                constraints.maxWidth <
                    AppExchangeRateTokens.directionMinWidth ||
                context.textScaler.scale(16) >
                    AppExchangeRateTokens.directionMaxFontSize;
            final from = _CurrencyUnit(currency: source, showUnit: true);
            final to = _TargetCurrencyButton(
              currency: target,
              onPressed: enabled ? onTargetPressed : null,
            );
            final arrow = ExcludeSemantics(
              child: Icon(
                stacked
                    ? Icons.arrow_downward_rounded
                    : Icons.arrow_forward_rounded,
                size: AppSizes.icon,
                color: context.colorScheme.onSurfaceVariant,
              ),
            );
            return stacked
                ? Column(
                    crossAxisAlignment: .stretch,
                    children: [
                      from,
                      Padding(
                        padding: const .symmetric(vertical: AppSpacing.sm),
                        child: Align(
                          alignment: AlignmentDirectional.centerStart,
                          child: arrow,
                        ),
                      ),
                      to,
                    ],
                  )
                : Row(
                    children: [
                      Expanded(child: from),
                      Padding(
                        padding: const .symmetric(horizontal: AppSpacing.md),
                        child: arrow,
                      ),
                      Expanded(child: to),
                    ],
                  );
          },
        ),
        const SizedBox(height: AppSpacing.xl),
        AppTextField(
          controller: controller,
          enabled: enabled,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          textDirection: .ltr,
          textInputAction: .done,
          style: AppExchangeRateTokens.inputStyleFor(context),
          decoration: AppInputDecorations.panel(
            context,
            InputDecoration(
              labelText: context.l10n.exchangeRate,
              floatingLabelBehavior: .always,
              hintText: NumberFormat('0.00', context.localeName).format(0),
              suffixText: target.code,
              suffixStyle: context.textTheme.titleMedium?.copyWith(
                color: context.colorScheme.onSurfaceVariant,
              ),
              contentPadding: const .symmetric(
                horizontal: AppSpacing.lg,
                vertical: AppSpacing.xl,
              ),
            ),
          ),
          onChanged: (value) => onChanged(normalizeDecimalInput(value)),
        ),
      ],
    ),
  );
}

class _TargetCurrencyButton extends StatelessWidget {
  const _TargetCurrencyButton({
    required this.currency,
    required this.onPressed,
  });

  final Currency currency;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) => Tooltip(
    message: context.l10n.changeCurrency,
    child: AppTextButton(
      onPressed: onPressed,
      style: AppExchangeRateTokens.currencyButtonFor(context),
      child: Row(
        children: [
          ExcludeSemantics(child: AppCurrencyBadge(currency: currency)),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Text(currency.code, style: context.textTheme.titleMedium),
          ),
          const SizedBox(width: AppSpacing.xs),
          const ExcludeSemantics(child: Icon(Icons.expand_more_rounded)),
        ],
      ),
    ),
  );
}
