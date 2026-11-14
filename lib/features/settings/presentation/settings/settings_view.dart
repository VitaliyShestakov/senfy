import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:senfy/app/app_bloc.dart';
import 'package:senfy/features/advertising/domain/interstitial_advertising.dart';
import 'package:senfy/features/companion/presentation/backup/companion_backup_screen.dart';
import 'package:senfy/features/ledger/domain/backup_repository.dart';
import 'package:senfy/features/ledger/domain/ledger.dart';
import 'package:senfy/features/ledger/domain/ledger_repository.dart';
import 'package:senfy/features/ledger/domain/use_cases.dart';
import 'package:senfy/features/ledger/presentation/categories/categories_screen.dart';
import 'package:senfy/features/ledger/presentation/currency/currency_screen.dart';
import 'package:senfy/features/ledger/presentation/home/bloc/home_bloc.dart';
import 'package:senfy/features/settings/domain/settings_information.dart';
import 'package:senfy/features/settings/presentation/about/about_app_screen.dart';
import 'package:senfy/features/settings/presentation/backup/backup_effect.dart';
import 'package:senfy/features/settings/presentation/backup/backup_restore_dialog.dart';
import 'package:senfy/features/settings/presentation/backup/backup_storage_help_sheet.dart';
import 'package:senfy/features/settings/presentation/settings/bloc/settings_bloc.dart';
import 'package:senfy/features/settings/presentation/settings/theme/settings_tokens.dart';
import 'package:senfy/features/settings/presentation/settings/theme_preference_dialog.dart';
import 'package:senfy/features/subscription/presentation/bloc/subscription_bloc.dart';
import 'package:senfy/features/subscription/presentation/effects/subscription_effect.dart';
import 'package:senfy/features/subscription/presentation/paywall/paywall_screen.dart';
import 'package:senfy/features/subscription/presentation/subscription/subscription_screen.dart';
import 'package:senfy/features/support/presentation/support_contact.dart';
import 'package:senfy/shared/extensions/build_context_extensions.dart';
import 'package:senfy/shared/feedback/friendly_error.dart';
import 'package:senfy/shared/feedback/notice_text.dart';
import 'package:senfy/shared/localization/language_labels.dart';
import 'package:senfy/shared/presentation/effects/presentation_effect.dart';
import 'package:senfy/shared/presentation/preferences/language_selection_screen.dart';
import 'package:senfy/shared/theme/components/settings_action_tokens.dart';
import 'package:senfy/shared/theme/components/sheet_header_tokens.dart';
import 'package:senfy/shared/theme/foundations/app_tokens.dart';
import 'package:senfy/shared/theme/foundations/neutral_surface_theme.dart';
import 'package:senfy/shared/ui_kit/buttons/premium_glass_button.dart';
import 'package:senfy/shared/ui_kit/feedback/app_message.dart';
import 'package:senfy/shared/ui_kit/feedback/notice_snack_bar.dart';
import 'package:senfy/shared/ui_kit/layout/app_brand_mark.dart';
import 'package:senfy/shared/ui_kit/layout/app_card.dart';
import 'package:senfy/shared/ui_kit/selection/preference_badge.dart';
import 'package:senfy/shared/ui_kit/selection/preference_field.dart';
import 'package:senfy/shared/ui_kit/selection/settings_action_row.dart';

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
              if (subscription.previewMode != null) ...[
                const SizedBox(height: AppSpacing.lg),
                _SettingsPremiumPreview(
                  isPremium: subscription.isPremium,
                  onChanged:
                      busy || subscription.busy || subscription.isReviewSession
                      ? null
                      : (enabled) => context.read<SubscriptionBloc>().add(
                          SubscriptionPreviewSelected(
                            enabled ? .premium : .free,
                          ),
                        ),
                ),
              ],
              if (!subscription.isPremium) ...[
                const SizedBox(height: AppSpacing.lg),
                _SettingsPremiumCard(isActive: false, onTap: _premium),
              ],
              _SettingsSectionTitle(context.l10n.companionBackup),
              AppPreferenceField(
                label: context.l10n.companionBackup,
                value: context.l10n.companionBackupDescription,
                leading: const AppPreferenceIconBadge(
                  icon: Icons.pets_outlined,
                ),
                onTap: busy
                    ? null
                    : () => Navigator.of(context).push<void>(
                        MaterialPageRoute(
                          builder: (_) => const CompanionBackupScreen(),
                        ),
                      ),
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
              _SettingsBackupSection(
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

class _SettingsPremiumPreview extends StatelessWidget {
  const _SettingsPremiumPreview({
    required this.isPremium,
    required this.onChanged,
  });

  final bool isPremium;
  final ValueChanged<bool>? onChanged;

  @override
  Widget build(BuildContext context) => AppCard(
    padding: .zero,
    child: Column(
      mainAxisSize: .min,
      crossAxisAlignment: .stretch,
      children: [
        MergeSemantics(
          child: AppSettingsActionRow(
            icon: Icons.science_outlined,
            title: context.l10n.testPremiumAccess,
            interactive: false,
            trailing: Switch.adaptive(value: isPremium, onChanged: onChanged),
          ),
        ),
        Padding(
          padding: const .fromLTRB(
            AppSpacing.lg,
            0,
            AppSpacing.lg,
            AppSpacing.lg,
          ),
          child: Text(
            context.l10n.developmentAccessNotice,
            style: context.textTheme.bodySmall,
          ),
        ),
      ],
    ),
  );
}

class _SettingsPremiumCard extends StatelessWidget {
  const _SettingsPremiumCard({required this.isActive, required this.onTap});

  final bool isActive;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => AppPremiumGlassButton(
    variant: .card,
    label: context.l10n.senfyPremium,
    subtitle: isActive
        ? context.l10n.premiumActive
        : context.l10n.moreInsightIntoYourEveryday,
    icon: Icons.diamond_outlined,
    onPressed: onTap,
  );
}

/// Uses the same card and icon sizes as the other settings preferences.
class _SettingsBackupSection extends StatelessWidget {
  const _SettingsBackupSection({required this.onSave, required this.onRestore});

  final VoidCallback? onSave;
  final VoidCallback? onRestore;

  @override
  Widget build(BuildContext context) => AppCard(
    padding: .zero,
    child: Column(
      crossAxisAlignment: .stretch,
      children: [
        AppPreferenceField(
          presentation: .grouped,
          label: context.l10n.backupCopyLabel,
          value: context.l10n.saveBackup,
          leading: const AppPreferenceIconBadge(icon: Icons.save_alt_outlined),
          onTap: onSave,
        ),
        const _DataDivider(),
        AppPreferenceField(
          presentation: .grouped,
          label: context.l10n.backupRestoreLabel,
          value: context.l10n.restoreBackup,
          leading: const AppPreferenceIconBadge(
            icon: Icons.restore_page_outlined,
          ),
          onTap: onRestore,
        ),
        const _DataDivider(),
        Semantics(
          button: true,
          child: InkWell(
            onTap: () => _showStorageHelp(context),
            child: Padding(
              padding: const .all(AppSpacing.lg),
              child: Row(
                children: [
                  const ExcludeSemantics(
                    child: AppPreferenceIconBadge(icon: Icons.folder_outlined),
                  ),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: .start,
                      children: [
                        Text(
                          context.l10n.backupStorageHelpTitle,
                          style: AppSettingsActionTokens.actionLabelFor(
                            context,
                          ),
                        ),
                        const SizedBox(height: AppSpacing.xs),
                        Text(
                          context.l10n.backupStorageWarning,
                          style: AppSettingsActionTokens.subtitleFor(context),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  ExcludeSemantics(
                    child: Icon(
                      Icons.chevron_right_rounded,
                      size: AppSizes.icon,
                      color: context.colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    ),
  );

  Future<void> _showStorageHelp(BuildContext context) async {
    if (ModalRoute.of(context)?.isCurrent != true) {
      return;
    }
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      showDragHandle: false,
      backgroundColor: AppNeutralSurfaceTheme.backgroundFor(
        context.theme.brightness,
      ),
      shape: const RoundedRectangleBorder(
        borderRadius: AppSheetHeaderTokens.borderRadius,
      ),
      clipBehavior: .antiAlias,
      constraints: const BoxConstraints(maxWidth: AppSizes.sheetWidth),
      sheetAnimationStyle: AppMotion.quickSheet,
      builder: (context) => Theme(
        data: AppNeutralSurfaceTheme.build(context.theme),
        child: const BackupStorageHelpSheet(),
      ),
    );
  }
}

class _DataDivider extends StatelessWidget {
  const _DataDivider();

  @override
  Widget build(BuildContext context) => Divider(
    height: 1,
    indent: AppSettingsTokens.preferenceDividerIndent,
    endIndent: AppSpacing.lg,
    color: context.colorScheme.outlineVariant.withValues(alpha: .65),
  );
}
