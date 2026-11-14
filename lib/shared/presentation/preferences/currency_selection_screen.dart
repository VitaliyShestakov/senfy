import 'package:material_ui/material_ui.dart';
import 'package:senfy/core/money.dart';
import 'package:senfy/shared/extensions/build_context_extensions.dart';
import 'package:senfy/shared/ui_kit/selection/preference_badge.dart';
import 'package:senfy/shared/ui_kit/selection/preference_option.dart';
import 'package:senfy/shared/ui_kit/selection/preference_selection_screen.dart';

class CurrencySelectionScreen extends StatelessWidget {
  const CurrencySelectionScreen({super.key, required this.selected});

  final Currency selected;

  @override
  Widget build(BuildContext context) => AppPreferenceSelectionScreen<Currency>(
    title: context.l10n.currency,
    currentLabel: context.l10n.yourCurrency,
    searchHint: context.l10n.searchCurrencies,
    emptyTitle: context.l10n.noMatchingCurrencies,
    emptyMessage: context.l10n.tryAnotherCurrencyQuery,
    selected: selected,
    options: List<AppPreferenceOption<Currency>>.generate(
      Currency.values.length,
      (index) {
        final currency = Currency.values[index];
        return .new(
          value: currency,
          title: '${currency.code}  ${currency.symbol}',
          leading: AppCurrencyBadge(currency: currency),
          searchText: currency.code,
        );
      },
      growable: false,
    ),
  );
}
