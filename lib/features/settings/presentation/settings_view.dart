import 'package:cashify/app/app_bloc.dart';
import 'package:cashify/app/presentation_effect.dart';
import 'package:cashify/features/ledger/domain/ledger.dart';
import 'package:cashify/features/ledger/domain/ledger_repository.dart';
import 'package:cashify/features/ledger/domain/use_cases.dart';
import 'package:cashify/features/subscription/presentation/paywall_screen.dart';
import 'package:cashify/features/subscription/presentation/subscription_bloc.dart';
import 'package:cashify/features/subscription/presentation/subscription_text.dart';
import 'package:cashify/shared/feedback/notice_text.dart';
import 'package:cashify/shared/localization.dart';
import 'package:cashify/shared/theme/app_tokens.dart';
import 'package:cashify/shared/ui_kit/app_widgets.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../shared/presentation/language_selection_screen.dart';
import '../../../shared/ui_kit/catalog_screen.dart';
import '../../../shared/ui_kit/preference_badge.dart';
import '../../../shared/ui_kit/preference_field.dart';
import '../../../shared/ui_kit/settings_tile.dart';
import '../../ledger/domain/backup_repository.dart';
import '../../ledger/presentation/categories_screen.dart';
import '../../ledger/presentation/currency_screen.dart';
import 'settings_bloc/settings_bloc.dart';
import 'settings_premium_card.dart';
import 'theme_preference_dialog.dart';

class SettingsView extends StatelessWidget {
  const SettingsView({super.key, required this.ledger});

  final Ledger ledger;

  @override
  Widget build(BuildContext context) => BlocProvider<SettingsBloc>(
    create: (context) => SettingsBloc(
      repository: context.read<LedgerRepository>(),
      backups: context.read<BackupRepository>(),
      restore: context.read<RestoreBackup>(),
      ledger: ledger,
    ),
    child: const _SettingsContent(),
  );
}

class _SettingsContent extends StatefulWidget {
  const _SettingsContent();

  @override
  State<_SettingsContent> createState() => _SettingsViewState();
}

class _SettingsViewState extends State<_SettingsContent> {
  bool _preferenceRouteOpen = false;

  SettingsBloc get bloc => context.read<SettingsBloc>();

  bool get busy => bloc.state.busy;

  @override
  Widget build(BuildContext context) {
    final subscription = context.watch<SubscriptionBloc>().state;
    final status = subscription.status;
    return BlocListener<AppBloc, AppState>(
      listenWhen: (previous, current) =>
          current.ledger != null && previous.ledger != current.ledger,
      listener: (context, state) =>
          bloc.add(SettingsLedgerUpdated(state.ledger!)),
      child: BlocConsumer<SettingsBloc, SettingsState>(
        listenWhen: (previous, current) =>
            current.effect != null && previous.effect?.id != current.effect?.id,
        listener: (context, state) {
          final effect = state.effect!;
          bloc.add(SettingsEffectHandled(effect.id));
          if (effect is RestoreConfirmationEffect) {
            confirmRestore(effect.candidate);
          }
          if (effect is PaywallRequestedEffect) {
            showPremium(context, feature: effect.feature);
          }
          if (effect is NoticeEffect) {
            showAppMessage(context, noticeText(context, effect.notice));
          }
          if (effect is FailureEffect) {
            showAppMessage(context, friendlyError(context, effect.failure));
          }
        },
        builder: (context, state) {
          final ledger = state.ledger;
          return Column(
            crossAxisAlignment: .start,
            children: [
              const SizedBox(height: AppSpacing.lg),
              SettingsPremiumCard(
                isActive: status == .active,
                onTap: () => showPremium(context),
              ),
              _SettingsSectionTitle(context.l10n.preferences),
              AppPreferenceField(
                label: context.l10n.language,
                value: ledger.settings.language.label(context.l10n),
                leading: AppLanguageBadge(language: ledger.settings.language),
                onTap: busy ? null : () => _language(context),
              ),
              const SizedBox(height: AppSpacing.md),
              AppPreferenceField(
                label: context.l10n.currency,
                value:
                    '${ledger.settings.currency.code}  ${ledger.settings.currency.symbol}',
                leading: AppCurrencyBadge(currency: ledger.settings.currency),
                onTap: busy ? null : () => _currency(context),
              ),
              const SizedBox(height: AppSpacing.md),
              AppPreferenceField(
                label: context.l10n.appearance,
                value: ledger.settings.theme.label(context.l10n),
                leading: AppPreferenceIconBadge(
                  icon: ledger.settings.theme.icon,
                ),
                onTap: busy ? null : () => _theme(context),
              ),
              const SizedBox(height: AppSpacing.md),
              AppPreferenceField(
                label: context.l10n.categories,
                value: context.l10n.personalizeYourTracker,
                leading: const AppPreferenceIconBadge(
                  icon: Icons.category_outlined,
                ),
                onTap: busy
                    ? null
                    : () => Navigator.push(
                        context,
                        MaterialPageRoute<void>(
                          builder: (_) => const CategoriesScreen(),
                        ),
                      ),
              ),
              _SettingsSectionTitle(context.l10n.yourData),
              AppSettingsGroup(
                items: [
                  _settingsItem(
                    Icons.save_alt_outlined,
                    context.l10n.saveBackup,
                    context.l10n.keepACopyOutsideTheDatabase,
                    busy ? null : export,
                  ),
                  _settingsItem(
                    Icons.restore_page_outlined,
                    context.l10n.restoreBackup,
                    context.l10n.replaceDataFromACashifyFile,
                    busy ? null : restore,
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Padding(
                padding: const .symmetric(horizontal: 8),
                child: Text(
                  context.l10n.onIphoneSavedBackupsAreInFiles,
                  style: context.textTheme.bodySmall,
                ),
              ),
              if (busy)
                const Padding(
                  padding: .all(AppSpacing.lg),
                  child: LinearProgressIndicator(),
                ),
              _SettingsSectionTitle(context.l10n.subscription),
              AppSettingsGroup(
                items: [
                  _settingsItem(
                    Icons.workspace_premium_outlined,
                    context.l10n.cashifyPremium,
                    subscriptionStatusText(context, subscription.details),
                    () => showPremium(context),
                  ),
                  _settingsItem(
                    Icons.restore,
                    context.l10n.restorePurchases,
                    context.l10n.subscriptionRestoreDescription,
                    subscription.busy
                        ? null
                        : () => context.read<SubscriptionBloc>().add(
                            const SubscriptionRestoreRequested(),
                          ),
                  ),
                  _settingsItem(
                    Icons.manage_accounts_outlined,
                    context.l10n.manageSubscription,
                    context.l10n.subscriptionManageDescription,
                    subscription.busy
                        ? null
                        : () => context.read<SubscriptionBloc>().add(
                            SubscriptionCustomerCenterRequested(
                              context.appLanguage,
                            ),
                          ),
                  ),
                ],
              ),
              if (kDebugMode) ...[
                ListTile(
                  leading: const Icon(Icons.palette_outlined),
                  title: Text(context.l10n.uiKit),
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute<void>(
                      builder: (_) => const UiKitCatalogScreen(),
                    ),
                  ),
                ),
              ],
              const SizedBox(height: 30),
              Center(
                child: Column(
                  children: [
                    Text(
                      context.l10n.appName.toLowerCase(),
                      style: const TextStyle(
                        fontWeight: .w800,
                        fontSize: 20,
                        letterSpacing: -.6,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      context.l10n.madeForAMoreMindfulEverydayV1,
                      textAlign: .center,
                      style: context.textTheme.bodySmall,
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  AppSettingsItem _settingsItem(
    IconData icon,
    String title,
    String subtitle,
    VoidCallback? onTap,
  ) => AppSettingsItem(
    icon: icon,
    title: title,
    subtitle: subtitle,
    onTap: busy ? null : onTap,
  );

  Future<void> _language(BuildContext context) async {
    if (busy || _preferenceRouteOpen) {
      return;
    }
    _preferenceRouteOpen = true;
    try {
      final selected = bloc.state.ledger.settings.language;
      final value = await Navigator.of(context).push<AppLanguage>(
        MaterialPageRoute<AppLanguage>(
          builder: (_) => LanguageSelectionScreen(selected: selected),
        ),
      );
      if (mounted && value != null && value != selected && !busy) {
        bloc.add(SettingsLanguageSelected(value));
      }
    } finally {
      _preferenceRouteOpen = false;
    }
  }

  Future<void> _currency(BuildContext context) async {
    if (busy || _preferenceRouteOpen) {
      return;
    }
    _preferenceRouteOpen = true;
    try {
      final ledger = bloc.state.ledger;
      await Navigator.of(context).push<void>(
        MaterialPageRoute<void>(builder: (_) => CurrencyScreen(ledger: ledger)),
      );
    } finally {
      _preferenceRouteOpen = false;
    }
  }

  Future<void> _theme(BuildContext context) async {
    final value = await showDialog<AppThemePreference>(
      context: context,
      builder: (context) =>
          ThemePreferenceDialog(selected: bloc.state.ledger.settings.theme),
    );
    if (value != null && mounted) {
      bloc.add(SettingsThemeSelected(value));
    }
  }

  void export() => bloc.add(const BackupExportRequested());

  void restore() => bloc.add(const BackupImportRequested());

  Future<void> confirmRestore(Ledger? candidate) async {
    if (candidate == null) {
      return;
    }
    final decision = await showDialog<_RestoreChoice>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(context.l10n.replaceYourData),
        content: Text(
          context.l10n.theBackupWillReplaceAllTransactionsCategories,
        ),
        actions: [
          AppTextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(context.l10n.cancel),
          ),
          AppTextButton(
            onPressed: () => Navigator.pop<_RestoreChoice>(context, .replace),
            child: Text(context.l10n.replaceWithoutSaving),
          ),
          AppPrimaryButton(
            onPressed: () =>
                Navigator.pop<_RestoreChoice>(context, .saveAndRestore),
            child: Text(context.l10n.saveAndRestore),
          ),
        ],
      ),
    );
    if (!mounted) {
      return;
    }
    if (decision == null) {
      bloc.add(const BackupRestoreCancelled());
    } else {
      bloc.add(BackupRestoreConfirmed(decision == .saveAndRestore));
    }
  }
}

class _SettingsSectionTitle extends StatelessWidget {
  const _SettingsSectionTitle(this.title);

  final String title;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const .fromLTRB(4, 16, 4, 8),
    child: Text(title, style: context.textTheme.titleSmall),
  );
}

enum _RestoreChoice { replace, saveAndRestore }
