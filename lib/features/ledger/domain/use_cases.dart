import 'backup_repository.dart';
import 'ledger.dart';
import 'ledger_repository.dart';

class ConversionPreview {
  const ConversionPreview(
    this.original,
    this.converted,
  );

  final Ledger original;
  final Ledger converted;
}

class ConvertCurrency {
  const ConvertCurrency(
    this.ledger,
    this.backups,
  );

  final LedgerRepository ledger;
  final BackupRepository backups;

  Future<ConversionPreview> preview(
    Currency currency,
    String rate,
  ) async {
    final original = await ledger.read();
    final target = currency;
    final exchange = ExchangeRate.parse(rate);
    final converted = Ledger(
      categories: original.categories,
      settings: original.settings.copyWith(currency: currency),
      entries: original.entries
          .map(
            (e) => e.withAmount(
              exchange.convert(
                e.amount,
                original.currency,
                target,
              ),
            ),
          )
          .toList(),
      budgets: original.budgets
          .map(
            (b) => CategoryBudget(
              categoryId: b.categoryId,
              month: b.month,
              amount: exchange.convert(
                b.amount,
                original.currency,
                target,
              ),
            ),
          )
          .toList(),
    );
    converted.validate();
    return ConversionPreview(
      original,
      converted,
    );
  }

  Future<bool> call(ConversionPreview preview) async {
    if (!await backups.save(preview.original)) {
      return false;
    }
    await ledger.replace(
      preview.converted,
      expected: preview.original,
    );
    return true;
  }
}

class RestoreBackup {
  const RestoreBackup(
    this.ledger,
    this.backups,
  );

  final LedgerRepository ledger;
  final BackupRepository backups;

  Future<Ledger?> pick() => backups.pick();

  Future<bool> call(
    Ledger candidate, {
    required bool saveCurrent,
  }) async {
    candidate.validate();
    if (saveCurrent && !await backups.save(await ledger.read())) {
      return false;
    }
    await ledger.replace(candidate);
    return true;
  }
}
