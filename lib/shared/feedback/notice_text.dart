import 'package:cashify/shared/extensions/build_context_extensions.dart';
import 'package:cashify/shared/feedback/ui_notice.dart';
import 'package:flutter/widgets.dart';

String noticeText(BuildContext context, UiNotice notice) => switch (notice) {
  .categoryArchived => context.l10n.categoryArchivedResult,
  .categoryRestored => context.l10n.categoryRestoredResult,
  .backupSaved => context.l10n.backupSavedResult,
  .cancelled => context.l10n.backupCancelledResult,
  .backupRestored => context.l10n.backupRestoredResult,
  .conversionSaved => context.l10n.conversionSavedResult,
  .conversionCancelled => context.l10n.conversionCancelledResult,
  .budgetsCopied => context.l10n.copiedBudgetsResult,
  .advertisingPrivacyUnavailable => context.l10n.adsPrivacyUnavailable,
  .advertisingPrivacyNotRequired => context.l10n.adsPrivacyNotRequired,
  .externalLinkUnavailable => context.l10n.externalLinkUnavailable,
};
