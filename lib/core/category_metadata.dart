import 'entry_type.dart';
import 'failures.dart';

// Persisted category metadata; these are data values, not Flutter colors.
const categoryColors = [
  0xFF51B89A,
  0xFFE8AB62,
  0xFF779DE5,
  0xFFAC8CDA,
  0xFFDF839C,
  0xFFE58076,
  0xFF7FB9C8,
  0xFF9DA55E,
  0xFFB69B82,
  0xFF94A4B2,
];

enum CategoryIcon {
  groceries('groceries'),
  cafe('cafe'),
  transport('transport'),
  home('home'),
  shopping('shopping'),
  health('health'),
  fun('fun'),
  education('education'),
  travel('travel'),
  other('other'),
  salary('salary'),
  freelance('freelance'),
  gift('gift'),
  investments('investments');

  const CategoryIcon(this.storageCode);

  final String storageCode;

  static CategoryIcon fromCode(String code) => values.firstWhere(
    (icon) => icon.storageCode == code,
    orElse: () => throw const DomainFailure(.category),
  );
}

enum BuiltInCategory {
  expenseGroceries(
    'expense_groceries',
    .expense,
    .groceries,
  ),
  expenseCafe(
    'expense_cafe',
    .expense,
    .cafe,
  ),
  expenseTransport(
    'expense_transport',
    .expense,
    .transport,
  ),
  expenseHome(
    'expense_home',
    .expense,
    .home,
  ),
  expenseShopping(
    'expense_shopping',
    .expense,
    .shopping,
  ),
  expenseHealth(
    'expense_health',
    .expense,
    .health,
  ),
  expenseFun(
    'expense_fun',
    .expense,
    .fun,
  ),
  expenseEducation(
    'expense_education',
    .expense,
    .education,
  ),
  expenseTravel(
    'expense_travel',
    .expense,
    .travel,
  ),
  expenseOther(
    'expense_other',
    .expense,
    .other,
  ),
  incomeSalary(
    'income_salary',
    .income,
    .salary,
  ),
  incomeFreelance(
    'income_freelance',
    .income,
    .freelance,
  ),
  incomeGift(
    'income_gift',
    .income,
    .gift,
  ),
  incomeInvestments(
    'income_investments',
    .income,
    .investments,
  ),
  incomeOther(
    'income_other',
    .income,
    .other,
  );

  const BuiltInCategory(
    this.storageId,
    this.type,
    this.icon,
  );

  final String storageId;
  final EntryType type;
  final CategoryIcon icon;

  static BuiltInCategory? fromId(String id) =>
      values.where((category) => category.storageId == id).firstOrNull;
}
