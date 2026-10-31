import 'dart:convert';

import 'package:cashify/features/ledger/data/dtos.dart';
import 'package:cashify/features/ledger/domain/ledger.dart';

class BackupCodec {
  static Map<String, Object?> toJson(Ledger value) => {
    'version': 1,
    'settings': AppSettingsDto.encode(value.settings),
    'categories': value.categories.map(CategoryDto.encode).toList(),
    'entries': value.entries.map(TransactionDto.encode).toList(),
    'budgets': value.budgets.map(CategoryBudgetDto.encode).toList(),
  };

  static String encode(Ledger value) =>
      const JsonEncoder.withIndent('  ').convert(toJson(value));

  static Ledger decode(String source) {
    try {
      final j = jsonDecode(source) as Map<String, Object?>;
      if (j['version'] != 1) {
        throw const DomainFailure(.backupVersion);
      }
      final ledger = Ledger(
        settings: AppSettingsDto.decode(j['settings'] as Map<String, Object?>),
        categories: (j['categories'] as List<Object?>)
            .map((c) => CategoryDto.decode(c as Map<String, Object?>))
            .toList(),
        entries: (j['entries'] as List<Object?>)
            .map((e) => TransactionDto.decode(e as Map<String, Object?>))
            .toList(),
        budgets: (j['budgets'] as List<Object?>)
            .map((b) => CategoryBudgetDto.decode(b as Map<String, Object?>))
            .toList(),
      );
      ledger.validate();
      return ledger;
    } catch (_) {
      throw const DomainFailure(.backup);
    }
  }
}
