import 'package:flutter/material.dart';

import '../../../shared/formatting/formatters.dart';
import '../../../shared/localization.dart';
import '../../../shared/theme/app_tokens.dart';
import '../../../shared/theme/conversion_preview_tokens.dart';
import '../../../shared/theme/neutral_surface_theme.dart';
import '../../../shared/ui_kit/app_widgets.dart';
import '../../../shared/ui_kit/embedded_list.dart';
import '../domain/use_cases.dart';
import 'category_visuals.dart';
import 'currency_bloc/currency_bloc.dart';
import 'ledger_widgets.dart';

/// Presents the existing preview without changing money or conversion rules.
class CurrencyConversionPreviewCard extends StatelessWidget {
  const CurrencyConversionPreviewCard({
    super.key,
    required this.preview,
    required this.lines,
  });

  final ConversionPreview preview;
  final List<ConversionLine> lines;

  @override
  Widget build(BuildContext context) => Theme(
    data: AppNeutralSurfaceTheme.build(context.theme),
    child: Builder(builder: _buildCard),
  );

  Widget _buildCard(BuildContext context) {
    final totals = lines.where(
      (line) => line.kind == .expenses || line.kind == .income,
    );
    final examples = lines.where(
      (line) => line.kind == .transaction || line.kind == .budget,
    );
    return AppCard(
      child: Column(
        crossAxisAlignment: .stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  context.l10n.beforeAfter,
                  style: AppConversionPreviewTokens.headingFor(context),
                ),
              ),
              const SizedBox(width: AppSpacing.md),
              Icon(
                Icons.currency_exchange_rounded,
                size: AppSizes.icon,
                color: context.colorScheme.primary,
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(
            context.l10n.transactionsBudgets(
              preview.original.entries.length.toString(),
              preview.original.budgets.length.toString(),
            ),
            style: AppConversionPreviewTokens.captionFor(context),
          ),
          const SizedBox(height: AppSpacing.lg),
          DecoratedBox(
            decoration: AppConversionPreviewTokens.panelFor(context),
            child: Padding(
              padding: const .all(AppSpacing.md),
              child: Column(
                crossAxisAlignment: .stretch,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          preview.original.currency.code,
                          style: AppConversionPreviewTokens.captionFor(context),
                        ),
                      ),
                      Expanded(
                        child: Text(
                          preview.converted.currency.code,
                          textAlign: .end,
                          style: AppConversionPreviewTokens.captionFor(context),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.md),
                  AppEmbeddedList<ConversionLine>(
                    items: totals,
                    separatorBuilder: (context, index) => const Padding(
                      padding: .symmetric(vertical: AppSpacing.md),
                      child: Divider(),
                    ),
                    itemBuilder: _buildLine,
                  ),
                ],
              ),
            ),
          ),
          if (examples.isNotEmpty) ...[
            const SizedBox(height: AppSpacing.xl),
            AppEmbeddedList<ConversionLine>(
              items: examples,
              separatorBuilder: (context, index) => const Padding(
                padding: .symmetric(vertical: AppSpacing.lg),
                child: Divider(),
              ),
              itemBuilder: _buildLine,
            ),
          ],
          const Padding(
            padding: .symmetric(vertical: AppSpacing.lg),
            child: Divider(),
          ),
          Row(
            crossAxisAlignment: .start,
            children: [
              ExcludeSemantics(
                child: Icon(
                  Icons.shield_outlined,
                  size: AppConversionPreviewTokens.arrowSize,
                  color: context.colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              Expanded(
                child: Text(
                  context.l10n.eachAmountIsRoundedToTheNew,
                  style: AppConversionPreviewTokens.captionFor(context),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildLine(BuildContext context, ConversionLine line) {
    final title = switch (line.kind) {
      .expenses => context.l10n.expenses,
      .income => context.l10n.income,
      .transaction =>
        preview.original.category(line.categoryId!).label(context.l10n),
      .budget => context.l10n.budgetCategory(
        preview.original.category(line.categoryId!).label(context.l10n),
      ),
    };
    final leading = switch (line.kind) {
      .expenses => Icon(
        Icons.arrow_outward_rounded,
        color: context.colors.expense,
        size: AppConversionPreviewTokens.arrowSize,
      ),
      .income => Icon(
        Icons.south_west_rounded,
        color: context.colors.income,
        size: AppConversionPreviewTokens.arrowSize,
      ),
      .transaction || .budget => CategoryAvatar(
        preview.original.category(line.categoryId!),
        size: AppConversionPreviewTokens.avatarSize,
      ),
    };
    return Column(
      crossAxisAlignment: .stretch,
      children: [
        Row(
          children: [
            ExcludeSemantics(child: leading),
            const SizedBox(width: AppSpacing.sm),
            Expanded(
              child: Text(
                title,
                style: AppConversionPreviewTokens.labelFor(context),
              ),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.sm),
        _ConversionAmounts(
          before: preview.original.currency.format(
            line.before,
            context.localeName,
          ),
          after: preview.converted.currency.format(
            line.after,
            context.localeName,
          ),
        ),
      ],
    );
  }
}

class _ConversionAmounts extends StatelessWidget {
  const _ConversionAmounts({required this.before, required this.after});

  final String before;
  final String after;

  @override
  Widget build(BuildContext context) {
    final beforeStyle = AppConversionPreviewTokens.originalAmountFor(context);
    final afterStyle = AppConversionPreviewTokens.convertedAmountFor(context);
    return LayoutBuilder(
      builder: (context, constraints) {
        final columnWidth =
            (constraints.maxWidth -
                AppConversionPreviewTokens.arrowSize -
                AppSpacing.sm * 2) /
            2;
        final stacked =
            _widthOf(context, before, beforeStyle) > columnWidth ||
            _widthOf(context, after, afterStyle) > columnWidth;
        final arrow = ExcludeSemantics(
          child: Icon(
            stacked
                ? Icons.arrow_downward_rounded
                : Icons.arrow_forward_rounded,
            size: AppConversionPreviewTokens.arrowSize,
            color: context.colorScheme.onSurfaceVariant,
          ),
        );
        if (stacked) {
          return Column(
            crossAxisAlignment: .start,
            children: [
              AppMoneyText(before, style: beforeStyle),
              Padding(
                padding: const .symmetric(vertical: AppSpacing.xs),
                child: arrow,
              ),
              AppMoneyText(after, style: afterStyle),
            ],
          );
        }
        return Row(
          children: [
            Expanded(child: AppMoneyText(before, style: beforeStyle)),
            const SizedBox(width: AppSpacing.sm),
            arrow,
            const SizedBox(width: AppSpacing.sm),
            Expanded(
              child: AppMoneyText(after, textAlign: .end, style: afterStyle),
            ),
          ],
        );
      },
    );
  }

  double _widthOf(BuildContext context, String value, TextStyle style) {
    final painter = TextPainter(
      text: TextSpan(text: value, style: style),
      textDirection: Directionality.of(context),
      textScaler: context.textScaler,
      maxLines: 1,
    )..layout();
    final width = painter.width;
    painter.dispose();
    return width;
  }
}
