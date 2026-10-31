import 'package:cashify/features/ledger/data/category_seeds.dart';
import 'package:cashify/features/ledger/domain/ledger.dart';

class CategoryDto {
  static Map<String, Object?> encode(Category value) => {
    'id': value.id,
    'type': value.type.name,
    'name': value.name,
    'nameRu': legacyCategoryNameRu(value),
    'icon': value.icon.storageCode,
    'color': value.color,
    'builtIn': value.builtIn,
    'archived': value.archived,
  };

  static Category decode(Map<String, Object?> j) {
    if (j['nameRu'] is! String || (j['nameRu'] as String).length > 60) {
      throw const DomainFailure(.category);
    }
    return Category(
      id: j['id'] as String,
      type: EntryType.values.byName(j['type'] as String),
      name: j['name'] as String,
      icon: CategoryIcon.fromCode(j['icon'] as String),
      color: j['color'] as int,
      builtIn: j['builtIn'] as bool,
      archived: j['archived'] as bool,
    );
  }
}

class TransactionDto {
  static Map<String, Object?> encode(Transaction value) => {
    'id': value.id,
    'type': value.type.name,
    'amount': value.amount,
    'categoryId': value.categoryId,
    'date': value.date,
    'note': value.note,
  };

  static Transaction decode(Map<String, Object?> j) => Transaction(
    id: j['id'] as String,
    type: EntryType.values.byName(j['type'] as String),
    amount: j['amount'] as int,
    categoryId: j['categoryId'] as String,
    date: j['date'] as String,
    note: j['note'] as String,
  );
}

class CategoryBudgetDto {
  static Map<String, Object?> encode(CategoryBudget value) => {
    'categoryId': value.categoryId,
    'month': value.month,
    'amount': value.amount,
  };

  static CategoryBudget decode(Map<String, Object?> j) => CategoryBudget(
    categoryId: j['categoryId'] as String,
    month: j['month'] as String,
    amount: j['amount'] as int,
  );
}

class AppSettingsDto {
  static Map<String, Object?> encode(AppSettings value) => {
    'currency': value.currency.code,
    'language': value.language.code,
    'theme': switch (value.theme) {
      .system => 'system',
      .light => 'light',
      .dark => 'dark',
    },
    'onboarded': value.onboarded,
  };

  static AppSettings decode(Map<String, Object?> j) => AppSettings(
    currency: Currency.fromCode(j['currency'] as String),
    language: AppLanguage.fromCode(j['language'] as String),
    theme: switch (j['theme']) {
      'system' => .system,
      'light' => .light,
      'dark' => .dark,
      _ => throw const DomainFailure(.settings),
    },
    onboarded: j['onboarded'] as bool,
  );
}
