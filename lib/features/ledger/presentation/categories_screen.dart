import 'package:cashify/app/app_bloc.dart';
import 'package:cashify/app/presentation_effect.dart';
import 'package:cashify/features/ledger/domain/ledger.dart';
import 'package:cashify/features/ledger/domain/ledger_repository.dart';
import 'package:cashify/features/ledger/presentation/ledger_widgets.dart';
import 'package:cashify/features/subscription/presentation/paywall_screen.dart';
import 'package:cashify/shared/feedback/notice_text.dart';
import 'package:cashify/shared/localization.dart';
import 'package:cashify/shared/theme/app_tokens.dart';
import 'package:cashify/shared/ui_kit/app_widgets.dart';
import 'package:cashify/shared/ui_kit/embedded_list.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'categories_bloc/categories_bloc.dart';
import 'category_editor.dart';
import 'category_visuals.dart';

class CategoriesScreen extends StatelessWidget {
  const CategoriesScreen({
    super.key,
  });

  @override
  Widget build(BuildContext context) => BlocProvider<CategoriesBloc>(
    create: (context) => CategoriesBloc(
      repository: context.read<LedgerRepository>(),
      ledger: context.read<AppBloc>().state.ledger!,
    ),
    child: const _CategoriesScreenView(),
  );
}

class _CategoriesScreenView extends StatefulWidget {
  const _CategoriesScreenView();

  @override
  State<_CategoriesScreenView> createState() => _CategoriesScreenState();
}

class _CategoriesScreenState extends State<_CategoriesScreenView> {
  CategoriesBloc get bloc => context.read<CategoriesBloc>();

  EntryType get type => bloc.state.type;

  @override
  Widget build(BuildContext context) {
    return BlocListener<AppBloc, AppState>(
      listenWhen: (previous, current) =>
          current.ledger != null && previous.ledger != current.ledger,
      listener: (context, state) =>
          bloc.add(CategoriesLedgerUpdated(state.ledger!)),
      child: BlocConsumer<CategoriesBloc, CategoriesState>(
        listenWhen: (previous, current) =>
            current.effect != null && previous.effect?.id != current.effect?.id,
        listener: (context, state) {
          final effect = state.effect!;
          bloc.add(CategoriesEffectHandled(effect.id));
          if (effect is PaywallRequestedEffect) {
            showPremium(
              context,
              feature: effect.feature,
            );
          }
          if (effect is NoticeEffect) {
            showAppMessage(
              context,
              noticeText(
                context,
                effect.notice,
              ),
            );
          }
          if (effect is FailureEffect) {
            showAppMessage(
              context,
              friendlyError(
                context,
                effect.failure,
              ),
            );
          }
        },
        builder: (context, state) {
          final ledger = state.ledger;
          return Scaffold(
            appBar: AppBar(title: Text(context.l10n.categories)),
            floatingActionButton: FloatingActionButton(
              onPressed: bloc.state.busy ? null : () => _edit(context, ledger),
              tooltip: context.l10n.newCategory,
              shape: const CircleBorder(),
              child: const Icon(Icons.add_rounded),
            ),
            body: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 700),
                child: ListView(
                  padding: const .fromLTRB(
                    20,
                    12,
                    20,
                    100,
                  ),
                  children: [
                    AppSegmentedControl<EntryType>(
                      segments: [
                        ButtonSegment(
                          value: .expense,
                          label: Text(context.l10n.expenses),
                        ),
                        ButtonSegment(
                          value: .income,
                          label: Text(context.l10n.income),
                        ),
                      ],
                      selected: {type},
                      onSelectionChanged: bloc.state.busy
                          ? null
                          : (value) => bloc.add(
                              CategoriesTypeSelected(value.first),
                            ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      context.l10n.freeIncludes3ActiveCustomCategoriesArchived,
                      style: context.textTheme.bodySmall,
                    ),
                    const SizedBox(height: 16),
                    AppCard(
                      padding: const .symmetric(horizontal: 12),
                      child: Column(
                        children: [
                          AppEmbeddedList(
                            items: state.active,
                            itemBuilder: (context, category) => _category(
                              context,
                              ledger,
                              category,
                            ),
                          ),
                        ],
                      ),
                    ),
                    if (state.archived.isNotEmpty) ...[
                      AppSectionTitle(context.l10n.archived),
                      AppCard(
                        padding: const .symmetric(horizontal: 12),
                        child: Column(
                          children: [
                            AppEmbeddedList(
                              items: state.archived,
                              itemBuilder: (context, category) => _category(
                                context,
                                ledger,
                                category,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _category(
    BuildContext context,
    Ledger ledger,
    Category category,
  ) => ListTile(
    contentPadding: const .symmetric(vertical: 4),
    leading: CategoryAvatar(category),
    title: Text(category.label(context.l10n)),
    subtitle: Text(
      category.builtIn ? context.l10n.builtIn : context.l10n.custom,
    ),
    onTap: category.builtIn || bloc.state.busy
        ? null
        : () => _edit(
            context,
            ledger,
            category,
          ),
    trailing: IconButton(
      tooltip: category.archived
          ? context.l10n.restoreCategory
          : context.l10n.archiveCategory,
      icon: Icon(
        category.archived ? Icons.unarchive_outlined : Icons.archive_outlined,
      ),
      onPressed: bloc.state.busy
          ? null
          : () => bloc.add(CategoryArchiveToggled(category)),
    ),
  );

  Future<void> _edit(
    BuildContext context,
    Ledger ledger, [
    Category? category,
  ]) => showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    constraints: const BoxConstraints(maxWidth: AppSizes.sheetWidth),
    builder: (_) => CategoryEditor(
      type: category?.type ?? type,
      category: category,
    ),
  );
}
