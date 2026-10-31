import 'package:cashify/features/subscription/domain/subscription.dart';
import 'package:cashify/shared/extensions/build_context_extensions.dart';
import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart';

String subscriptionStatusText(
  BuildContext context,
  SubscriptionDetails details,
) {
  final status = switch (details.status) {
    .unknown => context.l10n.subscriptionUnknown,
    .free => context.l10n.free,
    .active => context.l10n.premiumActive,
    .expired => context.l10n.premiumExpired,
  };
  final expiresAt = details.expiresAt;
  final period = details.status == .active && expiresAt != null
      ? details.willRenew
            ? context.l10n.subscriptionRenewsOn(
                DateFormat.yMMMd(context.localeName)
                    .format(expiresAt.toLocal()),
              )
            : context.l10n.subscriptionEndsOn(
                DateFormat.yMMMd(context.localeName)
                    .format(expiresAt.toLocal()),
              )
      : null;
  final parts = <String>[
    status,
    ?period,
    if (details.environment == .testStore) context.l10n.subscriptionTestMode,
  ];
  return parts.join(' · ');
}
