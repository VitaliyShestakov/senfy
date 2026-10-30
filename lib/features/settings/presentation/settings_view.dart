import 'package:cashify/app/app_bloc.dart';
import 'package:cashify/app/presentation_effect.dart';
import 'package:cashify/features/advertising/domain/interstitial_advertising.dart';
import 'package:cashify/features/ledger/domain/ledger.dart';
import 'package:cashify/features/ledger/domain/ledger_repository.dart';
import 'package:cashify/features/ledger/domain/use_cases.dart';
import 'package:cashify/features/subscription/presentation/paywall_screen.dart';
import 'package:cashify/features/subscription/presentation/subscription_bloc.dart';
import 'package:cashify/shared/feedback/notice_text.dart';
import 'package:cashify/shared/localization.dart';
import 'package:cashify/shared/theme/app_tokens.dart';
import 'package:cashify/shared/theme/settings_tokens.dart';
import 'package:cashify/shared/ui_kit/app_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../shared/presentation/language_selection_screen.dart';
import '../../../shared/ui_kit/notice_snack_bar.dart';
import '../../../shared/ui_kit/preference_badge.dart';
import '../../../shared/ui_kit/preference_field.dart';
import '../../../shared/ui_kit/settings_action_row.dart';
import '../../ledger/domain/backup_repository.dart';
import '../../ledger/presentation/categories_screen.dart';
import '../../ledger/presentation/currency_screen.dart';
import '../../ledger/presentation/home_bloc/home_bloc.dart';
import '../../subscription/presentation/subscription_screen.dart';
import '../domain/settings_information.dart';
import 'about_app_screen.dart';
import 'backup_restore_dialog.dart';
import 'settings_backup_section.dart';
import 'settings_bloc/settings_bloc.dart';
import 'settings_premium_card.dart';
import 'support_contact.dart';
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
      advertising: context.read<InterstitialAdvertising>(),
      information: context.read<SettingsInformation>(),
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
            showAppNoticeSnackBar(
              context,
              noticeText(context, effect.notice),
              icon: switch (effect.notice) {
                .backupSaved => Icons.file_download_done_rounded,
                .backupRestored => Icons.restore_rounded,
                .advertisingPrivacyNotRequired => Icons.info_outline_rounded,
                .advertisingPrivacyUnavailable ||
                .externalLinkUnavailable => Icons.error_outline_rounded,
                _ => null,
              },
            );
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
              if (subscription.status == .free ||
                  subscription.status == .expired) ...[
                const SizedBox(height: AppSpacing.lg),
                SettingsPremiumCard(isActive: false, onTap: _premium),
              ],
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
              SettingsBackupSection(
                onSave: busy ? null : export,
                onRestore: busy ? null : restore,
              ),
              _SettingsSectionTitle(context.l10n.additionalSettings),
              AppCard(
                padding: .zero,
                child: AppSettingsActionRow(
                  icon: Icons.credit_card_rounded,
                  iconColor: context.colorScheme.primary,
                  title: context.l10n.subscription,
                  onTap: busy || subscription.busy ? null : _subscription,
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              AppCard(
                padding: .zero,
                child: AppSettingsActionRow(
                  icon: Icons.mail_outline_rounded,
                  iconColor: context.colorScheme.primary,
                  title: context.l10n.contactSupport,
                  onTap: busy || subscription.busy ? null : _support,
                ),
              ),
              if (state.advertisingPrivacy == .required) ...[
                const SizedBox(height: AppSpacing.md),
                AppPreferenceField(
                  label: context.l10n.adsPrivacySubtitle,
                  value: context.l10n.adsPrivacyTitle,
                  leading: const AppPreferenceIconBadge(
                    icon: Icons.privacy_tip_outlined,
                  ),
                  onTap: busy || subscription.busy ? null : _privacyOptions,
                ),
              ],
              const SizedBox(height: AppSpacing.md),
              AppPreferenceField(
                value: context.l10n.aboutApp,
                leading: const AppBrandMark(size: AppSizes.listLeadingSize),
                onTap: busy || subscription.busy ? null : _about,
              ),
              if (busy)
                const Padding(
                  padding: .all(AppSpacing.lg),
                  child: LinearProgressIndicator(),
                ),
            ],
          );
        },
      ),
    );
  }

  void _privacyOptions() {
    bloc.add(
      SettingsPrivacyOptionsRequested(canPresent: _canPresentAdvertising),
    );
  }

  bool _canPresentAdvertising() =>
      mounted &&
      !_preferenceRouteOpen &&
      !context.read<SubscriptionBloc>().state.busy &&
      context.read<HomeBloc>().state.tab == .settings &&
      WidgetsBinding.instance.lifecycleState == .resumed &&
      ModalRoute.of(context)?.isCurrent == true;

  Future<void> _support() async {
    if (busy || _preferenceRouteOpen) {
      return;
    }
    _preferenceRouteOpen = true;
    try {
      await contactSupport(context);
    } finally {
      _preferenceRouteOpen = false;
    }
  }

  Future<void> _subscription() async {
    if (busy ||
        _preferenceRouteOpen ||
        context.read<SubscriptionBloc>().state.busy) {
      return;
    }
    _preferenceRouteOpen = true;
    try {
      await Navigator.of(context).push<void>(
        MaterialPageRoute<void>(builder: (_) => const SubscriptionScreen()),
      );
    } finally {
      _preferenceRouteOpen = false;
    }
  }

  Future<void> _about() async {
    if (busy || _preferenceRouteOpen) {
      return;
    }
    final settings = bloc;
    _preferenceRouteOpen = true;
    try {
      await Navigator.of(context).push<void>(
        MaterialPageRoute<void>(
          builder: (_) => BlocProvider.value(
            value: settings,
            child: const AboutAppScreen(),
          ),
        ),
      );
    } finally {
      _preferenceRouteOpen = false;
    }
  }

  Future<void> _premium() async {
    if (busy ||
        _preferenceRouteOpen ||
        context.read<SubscriptionBloc>().state.busy) {
      return;
    }
    _preferenceRouteOpen = true;
    try {
      await showPremium(context);
    } finally {
      _preferenceRouteOpen = false;
    }
  }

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
    final decision = await showDialog<BackupRestoreChoice>(
      context: context,
      builder: (_) => const BackupRestoreDialog(),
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
    padding: AppSettingsTokens.sectionPadding,
    child: Semantics(
      header: true,
      child: Text(title, style: AppSettingsTokens.sectionTitleFor(context)),
    ),
  );
}
