import 'dart:async';

import 'package:cashify/app/app_dependencies.dart';
import 'package:cashify/core/platform/launch_preferences.dart';
import 'package:cashify/features/ledger/data/database.dart';
import 'package:cashify/features/ledger/data/drift_ledger_repository.dart';
import 'package:cashify/features/ledger/domain/backup_repository.dart';
import 'package:cashify/features/ledger/domain/ledger.dart';
import 'package:cashify/features/subscription/domain/subscription.dart';
import 'package:cashify_test_support/demo_subscription_repository.dart';
import 'package:drift/native.dart';

class MemoryLaunchPreferences implements LaunchPreferences {
  MemoryLaunchPreferences({this.shown = false});

  bool shown;
  final marked = Completer<void>();

  @override
  Future<bool> wasPaywallShown() async => shown;

  @override
  Future<void> markPaywallShown() async {
    shown = true;
    if (!marked.isCompleted) {
      marked.complete();
    }
  }
}

class NoFiles implements BackupRepository {
  @override
  Future<Ledger?> pick() async => null;

  @override
  Future<bool> save(Ledger ledger) async => false;
}

class TestFixture {
  TestFixture({bool seen = false, PremiumStatus status = PremiumStatus.free}) {
    preferences = MemoryLaunchPreferences(shown: seen);
    subscriptions = DemoSubscriptionRepository(initialStatus: status);
    repository = DriftLedgerRepository(
      database,
      PremiumAccessPolicy(() => subscriptions.status),
    );
  }

  final database = CashifyDatabase.forTesting(NativeDatabase.memory());
  late final DriftLedgerRepository repository;
  late final MemoryLaunchPreferences preferences;
  late final DemoSubscriptionRepository subscriptions;

  AppDependencies get dependencies => AppDependencies(
    database: database,
    ledger: repository,
    backups: NoFiles(),
    subscriptions: subscriptions,
    launchPreferences: preferences,
  );

  Future<void> setup({
    bool onboarded = true,
    AppLanguage language = .english,
  }) async {
    await repository.initialize(language);
    await repository.saveSettings(
      AppSettings(onboarded: onboarded, language: language),
    );
  }

  Future<void> close() async {
    await subscriptions.close();
    await database.close();
  }
}
