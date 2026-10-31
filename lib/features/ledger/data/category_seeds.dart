import 'package:cashify/features/ledger/domain/ledger.dart';

const _seedNames = <BuiltInCategory, (String, String)>{
  .expenseGroceries: ('Groceries', 'Продукты'),
  .expenseCafe: ('Cafés & dining', 'Кафе и рестораны'),
  .expenseTransport: ('Transport', 'Транспорт'),
  .expenseHome: ('Home & bills', 'Жильё и счета'),
  .expenseShopping: ('Shopping', 'Покупки'),
  .expenseHealth: ('Health', 'Здоровье'),
  .expenseFun: ('Entertainment', 'Развлечения'),
  .expenseEducation: ('Education', 'Образование'),
  .expenseTravel: ('Travel', 'Путешествия'),
  .expenseOther: ('Other', 'Другое'),
  .incomeSalary: ('Salary', 'Зарплата'),
  .incomeFreelance: ('Freelance', 'Подработка'),
  .incomeGift: ('Gifts', 'Подарки'),
  .incomeInvestments: ('Investments', 'Инвестиции'),
  .incomeOther: ('Other income', 'Другие доходы'),
};

List<Category> defaultCategories() =>
    List<Category>.generate(BuiltInCategory.values.length, (index) {
      final category = BuiltInCategory.values[index];
      final colorIndex = category.type == .expense ? index : index - 10;
      return Category(
        id: category.storageId,
        type: category.type,
        name: _seedNames[category]!.$1,
        icon: category.icon,
        color: categoryColors[colorIndex],
        builtIn: true,
      );
    });

// Only for backward-compatible v1 DTOs. UI labels come exclusively from ARB.
String legacyCategoryNameRu(Category category) {
  if (!category.builtIn) {
    return category.name;
  }
  return _seedNames[BuiltInCategory.fromId(category.id)]?.$2 ?? category.name;
}
