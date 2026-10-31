import 'package:cashify/core/calendar.dart';
import 'package:cashify/core/category_metadata.dart';
import 'package:cashify/core/entry_type.dart';
import 'package:cashify/core/failures.dart';
import 'package:cashify/core/money.dart';
import 'package:cashify/features/settings/domain/app_settings.dart';

class Category {
  const Category({
    required this.id,
    required this.type,
    required this.name,
    required this.icon,
    required this.color,
    this.builtIn = false,
    this.archived = false,
  });

  final String id;
  final String name;
  final CategoryIcon icon;
  final EntryType type;
  final int color;
  final bool builtIn;
  final bool archived;

  Category copyWith({bool? archived}) => .new(
    id: id,
    type: type,
    name: name,
    icon: icon,
    color: color,
    builtIn: builtIn,
    archived: archived ?? this.archived,
  );
}

class Transaction {
  const Transaction({
    required this.id,
    required this.type,
    required this.amount,
    required this.categoryId,
    required this.date,
    this.note = '',
  });

  final String id;
  final String categoryId;
  final String date;
  final String note;
  final EntryType type;
  final int amount;

  Transaction withAmount(int value) => Transaction(
    id: id,
    type: type,
    amount: value,
    categoryId: categoryId,
    date: date,
    note: note,
  );
}

class CategoryBudget {
  const CategoryBudget({
    required this.categoryId,
    required this.month,
    required this.amount,
  });

  final String categoryId;
  final String month;
  final int amount;
}

class Ledger {
  Ledger({
    required List<Category> categories,
    List<Transaction> entries = const [],
    List<CategoryBudget> budgets = const [],
    this.settings = const AppSettings(),
  }) : categories = List<Category>.unmodifiable(categories),
       entries = List<Transaction>.unmodifiable(entries),
       budgets = List<CategoryBudget>.unmodifiable(budgets);

  final List<Category> categories;
  final List<Transaction> entries;
  final List<CategoryBudget> budgets;
  final AppSettings settings;

  Currency get currency => settings.currency;

  int get activeCustomCategoryCount => categories
      .where((category) => !category.builtIn && !category.archived)
      .length;

  Category category(String id) => categories.firstWhere((c) => c.id == id);

  List<Transaction> inPeriod(DateTime period, bool yearly) {
    final prefix = yearly ? '${period.year}-' : '${monthKey(period)}-';
    final records =
        entries.indexed
            .where((record) => record.$2.date.startsWith(prefix))
            .toList()
          ..sort((a, b) {
            final byDate = b.$2.date.compareTo(a.$2.date);
            // Entries retain insertion order; the latest one leads within a day.
            return byDate != 0 ? byDate : b.$1.compareTo(a.$1);
          });
    return records.map((record) => record.$2).toList();
  }

  int total(Iterable<Transaction> records, EntryType type) =>
      records.where((e) => e.type == type).fold(0, (sum, e) => sum + e.amount);

  int spent(String categoryId, String month) => entries
      .where(
        (e) =>
            e.type == .expense &&
            e.categoryId == categoryId &&
            e.date.startsWith('$month-'),
      )
      .fold(0, (sum, e) => sum + e.amount);

  void validate() {
    final ids = <String>{};
    final seeds = <String, EntryType>{
      for (final category in BuiltInCategory.values)
        category.storageId: category.type,
    };
    for (final c in categories) {
      if (c.id.isEmpty ||
          !ids.add(c.id) ||
          c.name.trim().isEmpty ||
          c.name.length > 60 ||
          c.color < 0 ||
          c.color > 0xFFFFFFFF ||
          (c.builtIn && (!seeds.containsKey(c.id) || seeds[c.id] != c.type)) ||
          (!c.builtIn && seeds.containsKey(c.id))) {
        throw const DomainFailure(.category);
      }
    }
    if (!seeds.keys.every(ids.contains)) {
      throw const DomainFailure(.categories);
    }
    final entryIds = <String>{};
    for (final e in entries) {
      if (e.id.isEmpty ||
          !entryIds.add(e.id) ||
          e.amount <= 0 ||
          e.amount > maxMinor ||
          !ids.contains(e.categoryId) ||
          category(e.categoryId).type != e.type ||
          e.note.length > 500) {
        throw const DomainFailure(.entry);
      }
      parseDate(e.date);
    }
    final budgetIds = <String>{};
    for (final b in budgets) {
      if (!ids.contains(b.categoryId) ||
          category(b.categoryId).type != .expense ||
          b.amount <= 0 ||
          b.amount > maxMinor ||
          !RegExp(r'^\d{4}-\d{2}$').hasMatch(b.month) ||
          !budgetIds.add('${b.month}:${b.categoryId}')) {
        throw const DomainFailure(.budget);
      }
      parseDate('${b.month}-01');
    }
  }
}
