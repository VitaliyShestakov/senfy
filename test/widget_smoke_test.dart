import 'package:cashify/app/cashify_app.dart';
import 'package:cashify/core/app_language.dart';
import 'package:cashify/features/ledger/presentation/home/bloc/home_tab.dart';
import 'package:cashify/l10n/generated/app_localizations_ru.dart';
import 'package:cashify/shared/ui_kit/inputs/app_text_form_field.dart';
import 'package:cashify/shared/ui_kit/navigation/bottom_navigation_bar.dart';
import 'package:cashify_test_support/fixture.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets(
    'localized startup offer is immediately dismissible and opens tracker',
    (tester) async {
      tester.view.physicalSize = const Size(390, 844);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      final strings = AppLocalizationsRu();
      final fixture = TestFixture();
      await fixture.setup(language: AppLanguage.russian);
      await tester.pumpWidget(CashifyApp(dependencies: fixture.dependencies));
      await tester.pumpAndSettle();
      expect(find.text('Продолжить бесплатно'), findsOneWidget);
      await tester.tap(find.text('Продолжить бесплатно'));
      await tester.pumpAndSettle();
      expect(find.byTooltip(strings.addTransaction), findsOneWidget);
      await tester.tap(find.byTooltip(strings.addTransaction));
      await tester.pumpAndSettle();
      await tester.enterText(find.byType(AppTextFormField).first, '125,50');
      await tester.tap(find.text(strings.categoryExpenseCafe));
      await tester.tap(find.byTooltip(strings.saveTransaction));
      await tester.pumpAndSettle();
      expect((await fixture.repository.read()).entries.single.amount, 12550);
      for (final label in [
        strings.history,
        strings.insights,
        strings.settings,
        strings.overview,
      ]) {
        await tester.tap(
          find.descendant(
            of: find.byType(AppBottomNavigationBar<HomeTab>),
            matching: find.text(label),
          ),
        );
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
      }
      expect(strings.categoriesCount(1), '1 категория');
      expect(strings.categoriesCount(2), '2 категории');
      expect(strings.categoriesCount(5), '5 категорий');
      expect(tester.takeException(), isNull);
      await tester.pumpWidget(const SizedBox());
      await tester.pumpAndSettle();
      await fixture.close();
    },
  );
}
