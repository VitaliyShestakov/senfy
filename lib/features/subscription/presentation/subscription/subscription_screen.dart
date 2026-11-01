import 'package:cashify/features/settings/domain/settings_information.dart';
import 'package:cashify/features/subscription/domain/subscription.dart';
import 'package:cashify/features/subscription/presentation/bloc/subscription_bloc.dart';
import 'package:cashify/features/subscription/presentation/paywall/paywall_screen.dart';
import 'package:cashify/features/subscription/presentation/subscription/theme/subscription_tokens.dart';
import 'package:cashify/shared/extensions/build_context_extensions.dart';
import 'package:cashify/shared/theme/components/settings_action_tokens.dart';
import 'package:cashify/shared/theme/foundations/app_tokens.dart';
import 'package:cashify/shared/ui_kit/buttons/app_text_button.dart';
import 'package:cashify/shared/ui_kit/feedback/notice_snack_bar.dart';
import 'package:cashify/shared/ui_kit/layout/app_card.dart';
import 'package:cashify/shared/ui_kit/selection/settings_action_row.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

class SubscriptionScreen extends StatefulWidget {
  const SubscriptionScreen({super.key});

  @override
  State<SubscriptionScreen> createState() => _SubscriptionScreenState();
}

class _SubscriptionScreenState extends State<SubscriptionScreen> {
  bool _openingOffer = false;
  bool _openingStore = false;

  SubscriptionBloc get bloc => context.read<SubscriptionBloc>();

  @override
  void initState() {
    super.initState();
    context.read<SubscriptionBloc>().add(const SubscriptionRefreshRequested());
  }

  Future<void> _upgrade() async {
    if (_openingOffer ||
        _openingStore ||
        bloc.state.busy ||
        bloc.state.isPremium) {
      return;
    }
    setState(() => _openingOffer = true);
    try {
      await Navigator.of(context).push<void>(
        MaterialPageRoute<void>(
          fullscreenDialog: true,
          builder: (_) => const PaywallScreen(),
        ),
      );
    } finally {
      if (mounted) {
        setState(() => _openingOffer = false);
      }
    }
  }

  Future<void> _cancelSubscription() async {
    if (_openingStore ||
        _openingOffer ||
        bloc.state.busy ||
        !bloc.state.isPremium ||
        bloc.state.details.environment != .store) {
      return;
    }
    setState(() => _openingStore = true);
    try {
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
    } finally {
      if (mounted) {
        setState(() => _openingStore = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) =>
      BlocBuilder<SubscriptionBloc, SubscriptionState>(
        builder: (context, state) {
          final busy = state.busy || _openingOffer || _openingStore;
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
                      if (state.previewMode == .premium ||
                          state.previewMode == .free) ...[
                        AppCard(
                          color: context.colorScheme.surfaceContainerLow,
                          child: Text(
                            context.l10n.onlyVisibleInDebugBuildsDoesNot,
                            style: context.textTheme.bodySmall,
                          ),
                        ),
                        const SizedBox(height: AppSpacing.md),
                      ],
                      _SubscriptionDetailsCard(
                        details: state.details,
                        onRestore: busy
                            ? null
                            : () => bloc.add(
                                const SubscriptionRestoreRequested(),
                              ),
                        onUpgrade: busy ? null : _upgrade,
                      ),
                      if (state.isPremium &&
                          state.previewMode != .premium &&
                          state.details.environment == .store) ...[
                        const SizedBox(height: AppSpacing.md),
                        AppTextButton(
                          onPressed: busy ? null : _cancelSubscription,
                          child: Text(context.l10n.cancelSubscription),
                        ),
                      ],
                      if (state.busy)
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
  });

  final SubscriptionDetails details;
  final VoidCallback? onRestore;
  final VoidCallback? onUpgrade;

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
          const _RowDivider(),
          AppSettingsActionRow(
            icon: Icons.restore_rounded,
            title: context.l10n.restorePurchases,
            onTap: onRestore,
          ),
          if (!active) ...[
            const _RowDivider(),
            AppSettingsActionRow(
              icon: Icons.auto_awesome_outlined,
              title: context.l10n.upgradeToPremium,
              accented: true,
              onTap: onUpgrade,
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
