import 'package:cashify/core/failures.dart';
import 'package:cashify/shared/extensions/build_context_extensions.dart';
import 'package:flutter/material.dart';

String friendlyError(BuildContext context, Object error) {
  final l10n = context.l10n;
  if (error is DomainFailure) {
    return switch (error.code) {
      .amount => l10n.errorAmount,
      .precision => l10n.errorPrecision,
      .rate => l10n.errorRate,
      .backup || .backupVersion => l10n.errorBackup,
      .staleConversion => l10n.errorStaleConversion,
      .category => l10n.categoryRequired,
      .categoryName => l10n.enterACategoryName,
      .undo => l10n.errorUndo,
      .overflow || .entry || .budget => l10n.errorConversion,
      .budgetExists => l10n.errorBudgetExists,
      .budgetChanged => l10n.errorBudgetChanged,
      .subscriptionNetwork => l10n.subscriptionNetwork,
      .subscriptionConfiguration => l10n.subscriptionConfiguration,
      .subscriptionUnavailable => l10n.subscriptionUnavailable,
      .subscriptionNotAllowed => l10n.subscriptionNotAllowed,
      .subscriptionUnsupported => l10n.subscriptionUnsupported,
      .subscriptionBusy => l10n.subscriptionBusy,
      .subscription => l10n.subscriptionError,
      _ => l10n.errorGeneric,
    };
  }
  return l10n.errorGeneric;
}
