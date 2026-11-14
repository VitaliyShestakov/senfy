import 'package:material_ui/material_ui.dart';
import 'package:senfy/features/ledger/domain/ledger.dart';
import 'package:senfy/l10n/generated/app_localizations.dart';

const categoryIcons = <CategoryIcon, IconData>{
  .groceries: Icons.shopping_basket_outlined,
  .cafe: Icons.local_cafe_outlined,
  .transport: Icons.directions_bus_outlined,
  .home: Icons.home_outlined,
  .shopping: Icons.shopping_bag_outlined,
  .health: Icons.favorite_border,
  .fun: Icons.sports_esports_outlined,
  .education: Icons.school_outlined,
  .travel: Icons.flight_outlined,
  .other: Icons.more_horiz,
  .salary: Icons.work_outline,
  .freelance: Icons.laptop_mac_outlined,
  .gift: Icons.card_giftcard_outlined,
  .investments: Icons.trending_up,
};

extension CategoryPresentation on Category {
  String label(AppLocalizations l10n) {
    if (!builtIn) {
      return name;
    }
    return switch (BuiltInCategory.fromId(id)) {
      .expenseGroceries => l10n.categoryExpenseGroceries,
      .expenseCafe => l10n.categoryExpenseCafe,
      .expenseTransport => l10n.categoryExpenseTransport,
      .expenseHome => l10n.categoryExpenseHome,
      .expenseShopping => l10n.categoryExpenseShopping,
      .expenseHealth => l10n.categoryExpenseHealth,
      .expenseFun => l10n.categoryExpenseFun,
      .expenseEducation => l10n.categoryExpenseEducation,
      .expenseTravel => l10n.categoryExpenseTravel,
      .expenseOther => l10n.categoryExpenseOther,
      .incomeSalary => l10n.categoryIncomeSalary,
      .incomeFreelance => l10n.categoryIncomeFreelance,
      .incomeGift => l10n.categoryIncomeGift,
      .incomeInvestments => l10n.categoryIncomeInvestments,
      .incomeOther => l10n.categoryIncomeOther,
      null => name,
    };
  }
}

String iconLabel(CategoryIcon key, AppLocalizations l10n) => switch (key) {
  .groceries => l10n.categoryExpenseGroceries,
  .cafe => l10n.categoryExpenseCafe,
  .transport => l10n.categoryExpenseTransport,
  .home => l10n.categoryExpenseHome,
  .shopping => l10n.categoryExpenseShopping,
  .health => l10n.categoryExpenseHealth,
  .fun => l10n.categoryExpenseFun,
  .education => l10n.categoryExpenseEducation,
  .travel => l10n.categoryExpenseTravel,
  .other => l10n.categoryExpenseOther,
  .salary => l10n.categoryIncomeSalary,
  .freelance => l10n.categoryIncomeFreelance,
  .gift => l10n.categoryIncomeGift,
  .investments => l10n.categoryIncomeInvestments,
};
