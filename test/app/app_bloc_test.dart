import 'package:cashify/app/app_bloc.dart';
import 'package:cashify/features/ledger/data/drift_ledger_repository.dart';
import 'package:cashify/features/ledger/domain/ledger.dart';
import 'package:cashify/features/subscription/domain/subscription.dart';
import 'package:flutter_test/flutter_test.dart';

import '../support/fixture.dart';

void main() {
  test(
    'first onboarding leads to one paywall; updates and dismiss lead home',
    () async {
      final fixture = TestFixture();
      await fixture.setup(onboarded: false);
      final bloc = AppBloc(
        ledgerRepository: fixture.repository,
        subscriptions: fixture.subscriptions,
        launchPreferences: fixture.preferences,
        initialLanguage: AppLanguage.english,
      );
      bloc.add(const AppStarted());
      await bloc.stream.firstWhere((s) => s.phase == AppPhase.onboarding);
      await fixture.repository.saveSettings(const AppSettings(onboarded: true));
      await bloc.stream.firstWhere((s) => s.phase == AppPhase.startupPaywall);
      bloc.add(const AppPaywallPresented());
      await fixture.preferences.marked.future;
      bloc.add(const AppPaywallDismissed());
      await bloc.stream.firstWhere((s) => s.phase == AppPhase.home);
      await fixture.repository.saveSettings(
        const AppSettings(
          onboarded: true,
          theme: AppThemePreference.dark,
        ),
      );
      final changed = await bloc.stream.firstWhere(
        (s) => s.ledger?.settings.theme == AppThemePreference.dark,
      );
      expect(
        changed.phase,
        AppPhase.home,
      );
      expect(
        fixture.preferences.shown,
        true,
      );
      await bloc.close();
      await fixture.close();
    },
  );
  for (final config in [
    (true, PremiumStatus.free),
    (false, PremiumStatus.active),
    (false, PremiumStatus.unknown),
  ]) {
    test(
      'startup skips offer for seen=${config.$1}, status=${config.$2.name}',
      () async {
        final fixture = TestFixture(
          seen: config.$1,
          status: config.$2,
        );
        await fixture.setup();
        final bloc = AppBloc(
          ledgerRepository: fixture.repository,
          subscriptions: fixture.subscriptions,
          launchPreferences: fixture.preferences,
          initialLanguage: AppLanguage.english,
        );
        bloc.add(const AppStarted());
        final result = await bloc.stream.firstWhere(
          (s) => s.phase != AppPhase.loading,
        );
        expect(
          result.phase,
          AppPhase.home,
        );
        await bloc.close();
        await fixture.close();
      },
    );
  }
  test(
    'initialization failure is recoverable and does not reset stored data',
    () async {
      final fixture = TestFixture();
      await fixture.setup();
      await fixture.repository.saveEntry(
        const Transaction(
          id: 'kept',
          type: EntryType.expense,
          amount: 100,
          categoryId: 'expense_cafe',
          date: '2026-10-28',
        ),
      );
      final broken = _FailingInitialization(fixture);
      final bloc = AppBloc(
        ledgerRepository: broken,
        subscriptions: fixture.subscriptions,
        launchPreferences: fixture.preferences,
        initialLanguage: AppLanguage.english,
      );
      bloc.add(const AppStarted());
      final result = await bloc.stream.firstWhere(
        (s) => s.phase == AppPhase.failure,
      );
      expect(
        result.error,
        isA<DomainFailure>(),
      );
      expect(
        (await fixture.repository.read()).entries.single.id,
        'kept',
      );
      await bloc.close();
      await fixture.close();
    },
  );
}

class _FailingInitialization extends DriftLedgerRepository {
  _FailingInitialization(TestFixture fixture)
    : super(
        fixture.database,
        PremiumAccessPolicy(() => PremiumStatus.free),
      );

  @override
  Future<void> initialize([AppLanguage language = .english]) async =>
      throw const DomainFailure(FailureCode.storage);
}
