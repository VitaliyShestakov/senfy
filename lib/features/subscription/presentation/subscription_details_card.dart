import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../shared/localization.dart';
import '../../../shared/theme/app_tokens.dart';
import '../../../shared/theme/settings_tokens.dart';
import '../../../shared/ui_kit/app_widgets.dart';
import '../../../shared/ui_kit/settings_action_row.dart';
import '../domain/subscription.dart';

class SubscriptionDetailsCard extends StatelessWidget {
  const SubscriptionDetailsCard({
    super.key,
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
              decoration: AppSettingsTokens.planBadgeFor(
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
                style: AppSettingsTokens.noteFor(context),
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
    indent: AppSettingsTokens.actionDividerIndent,
    endIndent: AppSpacing.lg,
    color: context.colorScheme.outlineVariant.withValues(alpha: .65),
  );
}
