import 'dart:async';

import 'package:cashify/features/ledger/domain/ledger.dart';
import 'package:cashify/features/ledger/domain/ledger_repository.dart';
import 'package:cashify/features/ledger/presentation/analytics/bloc/analytics_bloc.dart';
import 'package:cashify/features/ledger/presentation/budgets/bloc/budget_bloc.dart';
import 'package:cashify/features/ledger/presentation/entries/bloc/entry_bloc.dart';
import 'package:cashify/features/ledger/presentation/home/bloc/home_bloc.dart';
import 'package:cashify/features/subscription/domain/subscription.dart';
import 'package:cashify/features/subscription/presentation/bloc/subscription_bloc.dart';
import 'package:cashify/features/subscription/presentation/effects/subscription_effect.dart';
import 'package:cashify/shared/presentation/effects/presentation_effect.dart';
import 'package:cashify/shared/presentation/operation_status.dart';
import 'package:cashify_test_support/fixture.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late TestFixture fixture;
  late Ledger ledger;

  setUp(() async {
    fixture = TestFixture();
    await fixture.setup();
    ledger = await fixture.repository.read();
  });

  tearDown(() => fixture.close());

  test('history keeps typed immutable transaction groups', () {
    const entry = Transaction(
      id: 'history-entry',
      type: EntryType.expense,
      amount: 12550,
      categoryId: 'expense_cafe',
      date: '2026-10-28',
    );
    final state = HomeState(
      ledger: Ledger(categories: ledger.categories, entries: const [entry]),
      overviewPeriod: HomePeriod(date: DateTime(2026, 10)),
      historyPeriod: HomePeriod(date: DateTime(2026, 10)),
    );

    final history = state.history;
    final group = history['2026-10-28']!;
    expect(group, [entry]);
    expect(() => group.add(entry), throwsUnsupportedError);
    expect(() => history.clear(), throwsUnsupportedError);
    expect(state.copyWith(query: 'absent').history, isEmpty);
  });

  test(
    'duplicate writes are ignored, snapshots keep draft and effects',
    () async {
      final repository = _DelayedWrite();
      final bloc = EntryBloc(repository: repository, ledger: ledger);
      addTearDown(bloc.close);

      bloc
        ..add(const EntryAmountChanged('12,50'))
        ..add(const EntryNoteChanged('Coffee'))
        ..add(const EntryCategorySelected('expense_cafe'));
      await bloc.stream.firstWhere((state) => state.categoryId != null);
      bloc
        ..add(const EntrySaveRequested())
        ..add(const EntrySaveRequested());
      await repository.started.future;

      final updated = Ledger(
        categories: ledger.categories,
        settings: ledger.settings,
      );
      bloc
        ..add(EntryLedgerUpdated(updated))
        ..add(const EntryAmountChanged('999'));
      await bloc.stream.firstWhere((state) => identical(state.ledger, updated));
      expect(bloc.state.busy, isTrue);
      expect(bloc.state.amount, '12,50');
      expect(bloc.state.note, 'Coffee');
      expect(repository.calls, 1);

      final saved = bloc.stream.firstWhere(
        (state) => state.status == OperationStatus.success,
      );
      repository.complete.complete();
      final effect = (await saved).effect!;
      expect(effect, isA<CloseFormEffect>());
      expect(repository.entry!.amount, 1250);

      // A financial refresh must not replay a navigation effect. Only its ID
      // acknowledgement clears it, and subsequent snapshots keep it cleared.
      bloc.add(EntryLedgerUpdated(ledger));
      await bloc.stream.firstWhere((state) => identical(state.ledger, ledger));
      expect(bloc.state.effect, same(effect));
      bloc
        ..add(EntryEffectHandled(effect.id + 1))
        ..add(EntryEffectHandled(effect.id));
      await bloc.stream.firstWhere((state) => state.effect == null);
      bloc.add(EntryLedgerUpdated(updated));
      await bloc.stream.firstWhere((state) => identical(state.ledger, updated));
      expect(bloc.state.effect, isNull);
      expect(repository.calls, 1);
    },
  );

  test('budget paywall and ledger refresh preserve the form draft', () async {
    final bloc = BudgetBloc(
      repository: fixture.repository,
      ledger: ledger,
      month: DateTime(2026, 10),
    );
    addTearDown(bloc.close);
    bloc
      ..add(const BudgetAmountChanged('150,00'))
      ..add(const BudgetCategorySelected('expense_cafe'))
      ..add(const BudgetSaveRequested());
    final offered = await bloc.stream.firstWhere(
      (state) => state.effect is PaywallRequestedEffect,
    );
    final effect = offered.effect!;
    expect(offered.amount, '150,00');
    expect(offered.categoryId, 'expense_cafe');
    expect(offered.busy, isFalse);

    bloc.add(BudgetEffectHandled(effect.id));
    await bloc.stream.firstWhere((state) => state.effect == null);
    final updated = await fixture.repository.read();
    bloc.add(BudgetLedgerUpdated(updated));
    await bloc.stream.firstWhere((state) => identical(state.ledger, updated));
    expect(bloc.state.amount, '150,00');
    expect(bloc.state.categoryId, 'expense_cafe');
    expect(bloc.state.effect, isNull);
    expect((await fixture.repository.read()).budgets, isEmpty);
  });

  test(
    'reports react to data and access events; incompatible filter resets',
    () async {
      final home = HomeBloc(repository: fixture.repository, ledger: ledger);
      final analytics = AnalyticsBloc(
        repository: fixture.repository,
        access: fixture.dependencies.access,
        ledger: ledger,
        period: DateTime(2026, 10),
        yearly: false,
        premium: PremiumStatus.free,
      );
      addTearDown(home.close);
      addTearDown(analytics.close);

      home.add(HomeCategoriesFilterSelected({'expense_cafe'}));
      await home.stream.firstWhere((state) => state.categoryIds.isNotEmpty);
      home.add(const HomeTypeFilterSelected(EntryType.income));
      await home.stream.firstWhere((state) => state.type == EntryType.income);
      expect(home.state.categoryIds, isEmpty);

      await fixture.repository.saveEntry(
        const Transaction(
          id: 'expense',
          type: EntryType.expense,
          amount: 2500,
          categoryId: 'expense_cafe',
          date: '2026-10-28',
        ),
      );
      final updated = await fixture.repository.read();
      analytics.add(AnalyticsLedgerUpdated(updated));
      await analytics.stream.firstWhere(
        (state) => identical(state.ledger, updated),
      );
      expect(analytics.state.comparison, isNull);
      analytics.add(const AnalyticsPremiumChanged(PremiumStatus.active));
      await analytics.stream.firstWhere((state) => state.isPremium);
      expect(analytics.state.comparison!.expense.current, 2500);
      expect(analytics.state.annual[9].expense, 2500);
      analytics.add(const AnalyticsPremiumChanged(PremiumStatus.expired));
      await analytics.stream.firstWhere(
        (state) => state.premium == PremiumStatus.expired,
      );
      expect(analytics.state.comparison, isNull);
      expect(analytics.state.ledger.entries.single.amount, 2500);
    },
  );

  test(
    'purchase failures end loading and emit acknowledged feedback',
    () async {
      final bloc = SubscriptionBloc(_FailingSubscription());
      addTearDown(bloc.close);
      bloc.add(const SubscriptionPurchaseRequested());
      final failed = await bloc.stream.firstWhere(
        (state) => state.effect is FailureEffect,
      );
      expect(failed.busy, isFalse);
      expect(failed.status, PremiumStatus.free);
      expect(failed.error, isA<DomainFailure>());
      bloc.add(SubscriptionEffectHandled(failed.effect!.id));
      await bloc.stream.firstWhere((state) => state.effect == null);
      bloc.add(const SubscriptionRestoreRequested());
      final restored = await bloc.stream.firstWhere(
        (state) => state.effect is SubscriptionFeedbackEffect,
      );
      expect(restored.busy, isFalse);
      expect(restored.status, PremiumStatus.free);
    },
  );
}

class _DelayedWrite implements LedgerRepository {
  final started = Completer<void>();
  final complete = Completer<void>();
  int calls = 0;
  Transaction? entry;

  @override
  Future<void> saveEntry(Transaction value) async {
    calls++;
    entry = value;
    started.complete();
    await complete.future;
  }

  @override
  Object? noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _FailingSubscription implements SubscriptionRepository {
  @override
  SubscriptionDetails get details =>
      const .new(status: .free, environment: .testStore);

  @override
  Stream<SubscriptionDetails> watchDetails() => const Stream.empty();

  @override
  Future<void> initialize() async {}

  @override
  Future<void> refresh() async {}

  @override
  Future<SubscriptionOffering> loadOffering() async =>
      .new(identifier: 'fixture', options: const <SubscriptionOption>[]);

  @override
  PremiumStatus get status => PremiumStatus.free;

  @override
  List<SubscriptionPlan> get plans => const [SubscriptionPlan.monthly];

  @override
  Stream<PremiumStatus> watchStatus() => const Stream.empty();

  @override
  Future<SubscriptionActionResult> purchase(SubscriptionPlan plan) async =>
      throw StateError('Purchase failure');

  @override
  Future<SubscriptionActionResult> restore() async =>
      SubscriptionActionResult.nothingToRestore;

  @override
  Future<void> close() async {}
}
