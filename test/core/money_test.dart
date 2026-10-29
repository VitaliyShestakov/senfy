import 'package:cashify/features/ledger/data/category_seeds.dart';
import 'package:cashify/features/ledger/domain/ledger.dart';
import 'package:cashify/shared/formatting/formatters.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test(
    'exact positive decimal input with 0/2/3 currency digits',
    () {
      expect(
        parseMoney(
          '123,45',
          Currency.usd,
        ),
        12345,
      );
      expect(
        parseMoney(
          '0.10',
          Currency.usd,
        ),
        10,
      );
      expect(
        parseMoney(
          '001.01',
          Currency.usd,
        ),
        101,
      );
      expect(
        parseMoney(
          '12',
          Currency.jpy,
        ),
        12,
      );
      expect(
        parseMoney(
          '1.234',
          Currency.kwd,
        ),
        1234,
      );
      expect(
        parseMoney(
          '90000000000000',
          Currency.usd,
        ),
        maxMinor,
      );
      for (final value in [
        '0',
        '-1',
        '1e3',
        'NaN',
        '',
        '.',
        '1,2.3',
        '1.001',
        '90000000000000.01',
      ]) {
        expect(
          () => parseMoney(
            value,
            Currency.usd,
          ),
          throwsFormatException,
          reason: value,
        );
      }
      expect(
        () => parseMoney(
          '1.0',
          Currency.jpy,
        ),
        throwsFormatException,
      );
    },
  );
  test(
    'formatting preserves the last minor unit for large values',
    () {
      expect(
        Currency.usd.format(
          maxMinor - 1,
          'en',
        ),
        endsWith('.99'),
      );
      expect(
        Currency.kwd.format(
          1234,
          'en',
        ),
        endsWith('1.234'),
      );
      expect(
        Currency.rub.format(
          1234,
          'ru',
        ),
        contains('12,34'),
      );
    },
  );
  test(
    'exact half-up conversion across currency precisions',
    () {
      final half = ExchangeRate.parse('0.5');
      expect(
        half.convert(
          1,
          Currency.usd,
          Currency.eur,
        ),
        1,
      );
      expect(
        half.convert(
          1,
          Currency.jpy,
          Currency.kwd,
        ),
        500,
      );
      expect(
        ExchangeRate.parse('1').convert(
          1500,
          Currency.kwd,
          Currency.jpy,
        ),
        2,
      );
      expect(
        ExchangeRate.parse('1,234567890123').convert(
          100000,
          Currency.usd,
          Currency.eur,
        ),
        123457,
      );
      for (final value in ['0', '-1', '1e3', 'NaN', '1.0000000000001']) {
        expect(
          () => ExchangeRate.parse(value),
          throwsFormatException,
        );
      }
      expect(
        () => ExchangeRate.parse('999999999999').convert(
          maxMinor,
          Currency.jpy,
          Currency.kwd,
        ),
        throwsFormatException,
      );
    },
  );
  test(
    'calendar dates reject invalid days, preserve leap day and period boundaries',
    () {
      expect(
        dateKey(parseDate('2024-02-29')),
        '2024-02-29',
      );
      for (final value in [
        '2023-02-29',
        '2024-13-01',
        '2024-04-31',
        '2024-01-01T00:00:00Z',
        '1899-01-01',
      ]) {
        expect(
          () => parseDate(value),
          throwsFormatException,
        );
      }
      final ledger = Ledger(
        categories: defaultCategories(),
        entries: [
          const Transaction(
            id: '1',
            type: EntryType.expense,
            amount: 100,
            categoryId: 'expense_cafe',
            date: '2025-12-31',
          ),
          const Transaction(
            id: '2',
            type: EntryType.expense,
            amount: 200,
            categoryId: 'expense_cafe',
            date: '2026-01-01',
          ),
          const Transaction(
            id: '3',
            type: EntryType.income,
            amount: 500,
            categoryId: 'income_salary',
            date: '2026-01-31',
          ),
          const Transaction(
            id: '4',
            type: EntryType.expense,
            amount: 400,
            categoryId: 'expense_cafe',
            date: '2026-02-01',
          ),
        ],
      );
      expect(
        ledger.total(
          ledger.inPeriod(
            DateTime(
              2026,
              1,
            ),
            false,
          ),
          EntryType.expense,
        ),
        200,
      );
      expect(
        ledger.total(
          ledger.inPeriod(
            DateTime(
              2026,
              1,
            ),
            false,
          ),
          EntryType.income,
        ),
        500,
      );
      expect(
        ledger.total(
          ledger.inPeriod(
            DateTime(2026),
            true,
          ),
          EntryType.expense,
        ),
        600,
      );
      expect(
        ledger.spent(
          'expense_cafe',
          '2026-01',
        ),
        200,
      );
      expect(
        ledger.inPeriod(
          DateTime(2024),
          true,
        ),
        isEmpty,
      );
    },
  );
}
