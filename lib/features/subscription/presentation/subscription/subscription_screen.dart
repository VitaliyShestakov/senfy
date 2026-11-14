import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:senfy/features/settings/domain/settings_information.dart';
import 'package:senfy/features/subscription/domain/subscription.dart';
import 'package:senfy/features/subscription/presentation/bloc/subscription_bloc.dart';
import 'package:senfy/features/subscription/presentation/paywall/paywall_screen.dart';
import 'package:senfy/features/subscription/presentation/subscription/theme/subscription_tokens.dart';
import 'package:senfy/shared/extensions/build_context_extensions.dart';
import 'package:senfy/shared/feedback/friendly_error.dart';
import 'package:senfy/shared/theme/components/settings_action_tokens.dart';
import 'package:senfy/shared/theme/foundations/app_tokens.dart';
import 'package:senfy/shared/theme/foundations/neutral_surface_theme.dart';
import 'package:senfy/shared/ui_kit/buttons/app_primary_button.dart';
import 'package:senfy/shared/ui_kit/buttons/app_secondary_button.dart';
import 'package:senfy/shared/ui_kit/buttons/app_text_button.dart';
import 'package:senfy/shared/ui_kit/feedback/notice_snack_bar.dart';
import 'package:senfy/shared/ui_kit/inputs/app_text_field.dart';
import 'package:senfy/shared/ui_kit/layout/app_card.dart';
import 'package:senfy/shared/ui_kit/selection/preference_badge.dart';
import 'package:senfy/shared/ui_kit/selection/settings_action_row.dart';

enum _SubscriptionAction { offer, store, accessCode }

class SubscriptionScreen extends StatefulWidget {
  const SubscriptionScreen({super.key});

  @override
  State<SubscriptionScreen> createState() => _SubscriptionScreenState();
}

class _SubscriptionScreenState extends State<SubscriptionScreen> {
  _SubscriptionAction? _openingAction;

  SubscriptionBloc get bloc => context.read<SubscriptionBloc>();

  @override
  void initState() {
    super.initState();
    context.read<SubscriptionBloc>().add(const SubscriptionRefreshRequested());
  }

  Future<void> _openAction(
    _SubscriptionAction action,
    Future<void> Function() open,
  ) async {
    if (_openingAction != null ||
        bloc.state.busy ||
        bloc.state.loadingOffering) {
      return;
    }
    setState(() => _openingAction = action);
    try {
      await open();
    } finally {
      if (mounted) {
        setState(() => _openingAction = null);
      }
    }
  }

  Future<void> _upgrade() async {
    if (bloc.state.isPremium || bloc.state.isReviewSession) {
      return;
    }
    await _openAction(
      .offer,
      () => Navigator.of(context).push<void>(
        MaterialPageRoute<void>(
          fullscreenDialog: true,
          builder: (_) => const PaywallScreen(),
        ),
      ),
    );
  }

  Future<void> _accessCode() => _openAction(.accessCode, () {
    final subscriptionBloc = bloc;
    return showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (_) => BlocProvider.value(
        value: subscriptionBloc,
        child: const _AccessCodeDialog(),
      ),
    );
  });

  Future<void> _cancelSubscription() async {
    if (!bloc.state.details.canManageStoreSubscription) {
      return;
    }
    await _openAction(.store, () async {
      final opened = await context.read<SettingsInformation>().openLink(
        .storeSubscriptions,
      );
      if (mounted && !opened) {
        showAppNoticeSnackBar(
          context,
          context.l10n.externalLinkUnavailable,
          icon: Icons.info_outline_rounded,
        );
      }
    });
  }

  @override
  Widget build(
    BuildContext context,
  ) => BlocBuilder<SubscriptionBloc, SubscriptionState>(
    builder: (context, state) {
      final busy =
          state.busy || state.loadingOffering || _openingAction != null;
      return Scaffold(
        appBar: AppBar(title: Text(context.l10n.subscription)),
        body: SafeArea(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(
                maxWidth: AppSizes.contentWidth,
              ),
              child: ListView(
                padding: AppSpacing.page,
                children: [
                  if (!state.isReviewSession &&
                      (state.previewMode == .premium ||
                          state.previewMode == .free)) ...[
                    AppCard(
                      color: context.colorScheme.surfaceContainerLow,
                      child: Text(
                        context.l10n.developmentAccessNotice,
                        style: context.textTheme.bodySmall,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.md),
                  ],
                  _SubscriptionDetailsCard(
                    details: state.details,
                    onRestore: busy
                        ? null
                        : () => bloc.add(const SubscriptionRestoreRequested()),
                    onUpgrade: busy ? null : _upgrade,
                    onAccessCode: busy ? null : _accessCode,
                    onCheckAccess: busy
                        ? null
                        : () =>
                              bloc.add(const SubscriptionReviewAccessChecked()),
                    onDisconnectAccess: busy
                        ? null
                        : () => bloc.add(
                            const SubscriptionReviewAccessDisconnected(),
                          ),
                  ),
                  if (state.details.canManageStoreSubscription) ...[
                    const SizedBox(height: AppSpacing.md),
                    AppTextButton(
                      onPressed: busy ? null : _cancelSubscription,
                      child: Text(context.l10n.cancelSubscription),
                    ),
                  ],
                  if (state.busy && _openingAction != .accessCode)
                    const Padding(
                      padding: .all(AppSpacing.lg),
                      child: LinearProgressIndicator(),
                    ),
                ],
              ),
            ),
          ),
        ),
      );
    },
  );
}

class _SubscriptionDetailsCard extends StatelessWidget {
  const _SubscriptionDetailsCard({
    required this.details,
    required this.onRestore,
    required this.onUpgrade,
    required this.onAccessCode,
    required this.onCheckAccess,
    required this.onDisconnectAccess,
  });

  final SubscriptionDetails details;
  final VoidCallback? onRestore;
  final VoidCallback? onUpgrade;
  final VoidCallback? onAccessCode;
  final VoidCallback? onCheckAccess;
  final VoidCallback? onDisconnectAccess;

  @override
  Widget build(BuildContext context) {
    final active = details.status == .active;
    final status = switch (details.status) {
      .unknown => context.l10n.subscriptionUnknown,
      .free => context.l10n.free,
      .active => context.l10n.premiumBadgeLabel,
      .expired => context.l10n.premiumExpired,
    };
    final plan = switch (details.plan) {
      .annual => context.l10n.yearly,
      .monthly => context.l10n.monthly,
      .weekly => context.l10n.weekly,
      null => null,
    };
    final expiresAt = details.expiresAt;
    final date = expiresAt == null
        ? null
        : DateFormat.yMMMd(context.localeName).format(expiresAt.toLocal());
    final expiry = date == null
        ? null
        : details.willRenew && active
        ? context.l10n.subscriptionRenewsOn(date)
        : context.l10n.subscriptionEndsOn(date);
    final subtitle = <String>[
      if (details.reviewAccess == .connected) context.l10n.reviewAccessCode,
      if (active && plan != null) plan,
      ?expiry,
    ].join(' · ');
    return AppCard(
      padding: .zero,
      child: Column(
        crossAxisAlignment: .stretch,
        children: [
          AppSettingsActionRow(
            icon: active ? Icons.verified_outlined : Icons.credit_card_rounded,
            iconColor: context.colorScheme.primary,
            title: context.l10n.currentSubscriptionPlan,
            subtitle: subtitle.isEmpty ? null : subtitle,
            interactive: false,
            trailing: DecoratedBox(
              decoration: AppSubscriptionTokens.planBadgeFor(
                context,
                active: active,
              ),
              child: Padding(
                padding: const .symmetric(
                  horizontal: AppSpacing.sm,
                  vertical: AppSpacing.xs,
                ),
                child: Text(
                  status,
                  textAlign: .center,
                  style: context.textTheme.labelMedium?.copyWith(
                    fontWeight: .w600,
                  ),
                ),
              ),
            ),
          ),
          if (details.reviewAccess != .connected) ...[
            const _RowDivider(),
            AppSettingsActionRow(
              icon: Icons.restore_rounded,
              iconColor: context.colorScheme.primary,
              title: context.l10n.restorePurchases,
              onTap: onRestore,
            ),
          ],
          if (!active && details.reviewAccess != .connected) ...[
            const _RowDivider(),
            AppSettingsActionRow(
              icon: Icons.auto_awesome_outlined,
              iconColor: context.colorScheme.primary,
              title: context.l10n.upgradeToPremium,
              accented: true,
              onTap: onUpgrade,
            ),
          ],
          if (details.reviewAccess == .disconnected && !active) ...[
            const _RowDivider(),
            AppSettingsActionRow(
              icon: Icons.key_rounded,
              iconColor: context.colorScheme.primary,
              title: context.l10n.reviewAccessCode,
              onTap: onAccessCode,
            ),
          ],
          if (details.reviewAccess == .connected) ...[
            const _RowDivider(),
            AppSettingsActionRow(
              icon: Icons.refresh_rounded,
              iconColor: context.colorScheme.primary,
              title: context.l10n.reviewAccessCheck,
              onTap: onCheckAccess,
            ),
            const _RowDivider(),
            AppSettingsActionRow(
              icon: Icons.key_off_rounded,
              iconColor: context.colorScheme.primary,
              title: context.l10n.reviewAccessDisconnect,
              onTap: onDisconnectAccess,
            ),
          ],
          if (details.environment == .testStore)
            Padding(
              padding: const .fromLTRB(
                AppSpacing.lg,
                0,
                AppSpacing.lg,
                AppSpacing.md,
              ),
              child: Text(
                context.l10n.subscriptionTestMode,
                style: AppSettingsActionTokens.subtitleFor(context),
              ),
            ),
        ],
      ),
    );
  }
}

class _RowDivider extends StatelessWidget {
  const _RowDivider();

  @override
  Widget build(BuildContext context) => Divider(
    height: 1,
    indent: AppSettingsActionTokens.actionDividerIndent,
    endIndent: AppSpacing.lg,
    color: context.colorScheme.outlineVariant.withValues(alpha: .65),
  );
}

class _AccessCodeDialog extends StatelessWidget {
  const _AccessCodeDialog();

  @override
  Widget build(BuildContext context) => Theme(
    data: AppNeutralSurfaceTheme.build(context.theme),
    child: const _AccessCodeDialogForm(),
  );
}

class _AccessCodeDialogForm extends StatefulWidget {
  const _AccessCodeDialogForm();

  @override
  State<_AccessCodeDialogForm> createState() => _AccessCodeDialogFormState();
}

class _AccessCodeDialogFormState extends State<_AccessCodeDialogForm> {
  final _controller = TextEditingController();
  bool _submitted = false;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _activate() {
    final bloc = context.read<SubscriptionBloc>();
    if (bloc.state.busy) {
      return;
    }
    final code = _controller.text.trim();
    setState(() => _submitted = true);
    if (code.isEmpty) {
      return;
    }
    FocusScope.of(context).unfocus();
    bloc.add(SubscriptionReviewAccessActivated(code));
  }

  void _codeChanged(String value) {
    if (_submitted) {
      setState(() => _submitted = false);
    }
  }

  void _codeSubmitted(String value) {
    _activate();
  }

  void _onAccessChanged(BuildContext context, SubscriptionState state) {
    if (state.error == null && state.isReviewSession && state.isPremium) {
      Navigator.of(context).pop();
    }
  }

  @override
  Widget build(
    BuildContext context,
  ) => BlocConsumer<SubscriptionBloc, SubscriptionState>(
    listenWhen: (previous, current) =>
        previous.reviewOperation == .activating &&
        current.reviewOperation == .idle,
    listener: _onAccessChanged,
    builder: (context, state) {
      final error = state.error;
      final errorText = !_submitted || state.busy
          ? null
          : _controller.text.trim().isEmpty
          ? context.l10n.reviewAccessInvalidCode
          : error == null
          ? null
          : friendlyError(context, error);
      return PopScope(
        canPop: !state.busy,
        child: Dialog(
          backgroundColor: context.colorScheme.surface,
          surfaceTintColor: AppColors.transparent,
          insetPadding: const .all(AppSpacing.xxl),
          constraints: const BoxConstraints(
            maxWidth: AppAccessCodeDialogTokens.maxWidth,
          ),
          shape: AppAccessCodeDialogTokens.shapeFor(context),
          child: SingleChildScrollView(
            padding: const .all(AppSpacing.xxl),
            child: Column(
              mainAxisSize: .min,
              crossAxisAlignment: .stretch,
              children: [
                Row(
                  children: [
                    const ExcludeSemantics(
                      child: AppPreferenceIconBadge(icon: Icons.key_rounded),
                    ),
                    const SizedBox(width: AppSpacing.md),
                    Expanded(
                      child: Semantics(
                        header: true,
                        child: Text(
                          context.l10n.reviewAccessCode,
                          style: AppAccessCodeDialogTokens.titleFor(context),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.xl),
                AppTextField(
                  controller: _controller,
                  enabled: !state.busy,
                  autofocus: true,
                  autocorrect: false,
                  enableSuggestions: false,
                  keyboardType: .visiblePassword,
                  maxLines: 1,
                  textDirection: .ltr,
                  textInputAction: .done,
                  onChanged: _codeChanged,
                  onSubmitted: _codeSubmitted,
                  style: AppAccessCodeDialogTokens.inputFor(context),
                  decoration: InputDecoration(
                    labelText: context.l10n.reviewAccessCode,
                    floatingLabelBehavior: .never,
                    enabledBorder: errorText == null
                        ? null
                        : context.theme.inputDecorationTheme.errorBorder,
                    focusedBorder: errorText == null
                        ? null
                        : context.theme.inputDecorationTheme.focusedErrorBorder,
                    isDense: true,
                    filled: true,
                    fillColor: context.colorScheme.surfaceContainerLow,
                  ),
                ),
                if (errorText != null) ...[
                  const SizedBox(height: AppSpacing.sm),
                  Semantics(
                    liveRegion: true,
                    child: Text(
                      errorText,
                      textAlign: .start,
                      style: AppAccessCodeDialogTokens.errorFor(context),
                    ),
                  ),
                ],
                if (state.busy) ...[
                  const SizedBox(height: AppSpacing.md),
                  const LinearProgressIndicator(),
                ],
                const SizedBox(height: AppSpacing.xl),
                Row(
                  children: [
                    Expanded(
                      child: AppSecondaryButton(
                        onPressed: state.busy
                            ? null
                            : () => Navigator.of(context).pop(),
                        style: AppAccessCodeDialogTokens.cancelFor(context),
                        child: Text(context.l10n.cancel, textAlign: .center),
                      ),
                    ),
                    const SizedBox(width: AppSpacing.md),
                    Expanded(
                      child: AppPrimaryButton(
                        onPressed: state.busy ? null : _activate,
                        style: AppAccessCodeDialogTokens.activateFor(context),
                        child: Text(
                          context.l10n.reviewAccessActivate,
                          textAlign: .center,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      );
    },
  );
}
