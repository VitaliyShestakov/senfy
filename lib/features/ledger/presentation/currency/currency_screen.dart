import 'package:cashify/app/app_bloc.dart';
import 'package:cashify/features/ledger/domain/ledger.dart';
import 'package:cashify/features/ledger/domain/ledger_repository.dart';
import 'package:cashify/features/ledger/domain/use_cases.dart';
import 'package:cashify/features/ledger/presentation/currency/bloc/currency_bloc.dart';
import 'package:cashify/features/ledger/presentation/currency/currency_effect.dart';
import 'package:cashify/features/ledger/presentation/currency/theme/conversion_preview_tokens.dart';
import 'package:cashify/features/ledger/presentation/shared/category_visuals.dart';
import 'package:cashify/features/ledger/presentation/shared/ledger_widgets.dart';
import 'package:cashify/features/subscription/presentation/effects/subscription_effect.dart';
import 'package:cashify/features/subscription/presentation/paywall/paywall_screen.dart';
import 'package:cashify/shared/extensions/build_context_extensions.dart';
import 'package:cashify/shared/feedback/friendly_error.dart';
import 'package:cashify/shared/feedback/notice_text.dart';
import 'package:cashify/shared/formatting/formatters.dart';
import 'package:cashify/shared/presentation/effects/presentation_effect.dart';
import 'package:cashify/shared/presentation/preferences/currency_selection_screen.dart';
import 'package:cashify/shared/theme/foundations/app_tokens.dart';
import 'package:cashify/shared/theme/foundations/neutral_surface_theme.dart';
import 'package:cashify/shared/ui_kit/buttons/app_primary_button.dart';
import 'package:cashify/shared/ui_kit/feedback/app_confirmation.dart';
import 'package:cashify/shared/ui_kit/feedback/app_message.dart';
import 'package:cashify/shared/ui_kit/inputs/exchange_rate_field.dart';
import 'package:cashify/shared/ui_kit/layout/app_card.dart';
import 'package:cashify/shared/ui_kit/layout/app_money_text.dart';
import 'package:cashify/shared/ui_kit/layout/embedded_list.dart';
import 'package:cashify/shared/ui_kit/selection/preference_badge.dart';
import 'package:cashify/shared/ui_kit/selection/preference_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CurrencyScreen extends StatelessWidget {
  const CurrencyScreen({super.key, required this.ledger});

  final Ledger ledger;

  @override
  Widget build(BuildContext context) => BlocProvider<CurrencyBloc>(
    create: (context) => CurrencyBloc(
      repository: context.read<LedgerRepository>(),
      convert: context.read<ConvertCurrency>(),
      ledger: ledger,
    ),
    child: const _CurrencyScreenView(),
  );
}

class _CurrencyScreenView extends StatefulWidget {
  const _CurrencyScreenView();

  @override
  State<_CurrencyScreenView> createState() => _CurrencyScreenState();
}

class _CurrencyScreenState extends State<_CurrencyScreenView> {
  final TextEditingController rate = .new();
  bool _pickerOpen = false;

  CurrencyBloc get bloc => context.read<CurrencyBloc>();

  Currency get target => bloc.state.target;

  bool get busy => bloc.state.busy;

  String? get error => bloc.state.error == null
      ? null
      : friendlyError(context, bloc.state.error!);

  @override
  void dispose() {
    rate.dispose();
    super.dispose();
  }

  Future<void> _selectTarget() async {
    if (busy || _pickerOpen) {
      return;
    }
    _pickerOpen = true;
    try {
      final selected = target;
      final value = await Navigator.of(context).push<Currency>(
        MaterialPageRoute<Currency>(
          builder: (_) => CurrencySelectionScreen(selected: selected),
        ),
      );
      if (mounted && value != null && value != selected && !busy) {
        bloc.add(CurrencyTargetSelected(value));
      }
    } finally {
      _pickerOpen = false;
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<AppBloc, AppState>(
      listenWhen: (previous, current) =>
          current.ledger != null && previous.ledger != current.ledger,
      listener: (context, state) =>
          bloc.add(CurrencyLedgerUpdated(state.ledger!)),
      child: BlocConsumer<CurrencyBloc, CurrencyState>(
        listenWhen: (previous, current) =>
            current.effect != null && previous.effect?.id != current.effect?.id,
        listener: (context, state) {
          final effect = state.effect!;
          bloc.add(CurrencyEffectHandled(effect.id));
          if (effect is CloseFormEffect) {
            Navigator.pop(context);
          }
          if (effect is ConversionConfirmationEffect) {
            convert();
          }
          if (effect is PaywallRequestedEffect) {
            showPremium(context, feature: effect.feature);
          }
          if (effect is NoticeEffect) {
            showAppMessage(context, noticeText(context, effect.notice));
          }
          if (effect is FailureEffect) {
            showAppMessage(context, friendlyError(context, effect.failure));
          }
        },
        builder: (context, state) {
          final hasData = state.hasData;
          return Scaffold(
            appBar: AppBar(title: Text(context.l10n.changeCurrency)),
            body: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(
                  maxWidth: AppSizes.sheetWidth,
                ),
                child: ListView(
                  padding: const .all(AppSpacing.xxl),
                  children: [
                    AppCard(
                      child: Column(
                        crossAxisAlignment: .start,
                        children: [
                          const Icon(
                            Icons.currency_exchange,
                            color: AppColors.brand,
                            size: 32,
                          ),
                          const SizedBox(height: 16),
                          Text(
                            context.l10n.oneCurrencyAClearPicture,
                            style: context.textTheme.titleLarge,
                          ),
                          const SizedBox(height: 10),
                          Text(
                            hasData
                                ? context
                                      .l10n
                                      .allTransactionsAndBudgetsWillBeConverted
                                : context
                                      .l10n
                                      .chooseTheCurrencyForYourTransactionsAnd,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 24),
                    AppPreferenceField(
                      label: context.l10n.newCurrency,
                      value: '${target.code}  ${target.symbol}',
                      leading: AppCurrencyBadge(currency: target),
                      onTap: busy ? null : _selectTarget,
                    ),
                    if (hasData) ...[
                      const SizedBox(height: 20),
                      AppExchangeRateField(
                        source: state.ledger.settings.currency,
                        target: target,
                        controller: rate,
                        enabled: !busy,
                        onTargetPressed: _selectTarget,
                        onChanged: (value) =>
                            bloc.add(CurrencyRateChanged(value)),
                      ),
                    ],
                    if (error != null)
                      Padding(
                        padding: const .only(top: 16),
                        child: Text(
                          error!,
                          style: const TextStyle(color: AppColors.expense),
                        ),
                      ),
                    const SizedBox(height: 24),
                    AppPrimaryButton(
                      onPressed:
                          busy || target == state.ledger.settings.currency
                          ? null
                          : () => bloc.add(const CurrencyPreviewRequested()),
                      child: Text(
                        hasData
                            ? context.l10n.previewConversion
                            : context.l10n.saveCurrency,
                      ),
                    ),
                    if (state.preview case final currentPreview?) ...[
                      const SizedBox(height: AppSpacing.xxl),
                      _CurrencyConversionPreviewCard(
                        preview: currentPreview,
                        lines: state.conversionLines,
                      ),
                      const SizedBox(height: 20),
                      AppPrimaryButton.icon(
                        onPressed: busy
                            ? null
                            : () =>
                                  bloc.add(const CurrencyConversionRequested()),
                        icon: const Icon(Icons.save_alt),
                        label: Text(context.l10n.saveBackupConvert),
                      ),
                    ],
                    if (busy)
                      const Padding(
                        padding: .all(AppSpacing.xl),
                        child: Center(child: CircularProgressIndicator()),
                      ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Future<void> convert() async {
    if (await showAppConfirmation(
      context,
      context.l10n.convertAllYourData,
      context.l10n.transactionsAndBudgetsWillChangeToUndo,
    )) {
      if (mounted) {
        bloc.add(const CurrencyConversionConfirmed());
      }
    }
  }
}

/// Presents the existing preview without changing money or conversion rules.
class _CurrencyConversionPreviewCard extends StatelessWidget {
  const _CurrencyConversionPreviewCard({
    required this.preview,
    required this.lines,
  });

  final ConversionPreview preview;
  final List<ConversionLine> lines;

  @override
  Widget build(BuildContext context) => Theme(
    data: AppNeutralSurfaceTheme.build(context.theme),
    child: _ConversionPreviewContent(preview: preview, lines: lines),
  );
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

class _ConversionPreviewContent extends StatelessWidget {
  const _ConversionPreviewContent({required this.preview, required this.lines});

  final ConversionPreview preview;
  final List<ConversionLine> lines;

  @override
  Widget build(BuildContext context) {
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
                    itemBuilder: (context, line) =>
                        _ConversionPreviewLine(preview: preview, line: line),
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
              itemBuilder: (context, line) =>
                  _ConversionPreviewLine(preview: preview, line: line),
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
}

class _ConversionPreviewLine extends StatelessWidget {
  const _ConversionPreviewLine({required this.preview, required this.line});

  final ConversionPreview preview;
  final ConversionLine line;

  @override
  Widget build(BuildContext context) {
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
