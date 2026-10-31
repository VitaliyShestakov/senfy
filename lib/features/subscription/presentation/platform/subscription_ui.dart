import 'package:cashify/core/app_language.dart';
import 'package:cashify/core/failures.dart';
import 'package:cashify/features/subscription/domain/subscription.dart';
import 'package:cashify/shared/extensions/build_context_extensions.dart';
import 'package:flutter/material.dart';

/// Presentation boundary: SDK objects never enter Bloc events or state.
abstract interface class SubscriptionUi {
  Future<void> configureLanguage(AppLanguage language);

  /// SDK widget factory exception: native paywalls are injected at composition.
  /// Application screen sections must use Widget classes instead of helpers.
  Widget paywall({
    required String offeringId,
    required VoidCallback onStarted,
    required ValueChanged<SubscriptionActionResult> onFinished,
    required ValueChanged<DomainFailure> onFailure,
    required VoidCallback onDismiss,
  });
}

class UnavailableSubscriptionUi implements SubscriptionUi {
  const UnavailableSubscriptionUi();

  @override
  Future<void> configureLanguage(AppLanguage language) async {}

  @override
  Widget paywall({
    required String offeringId,
    required VoidCallback onStarted,
    required ValueChanged<SubscriptionActionResult> onFinished,
    required ValueChanged<DomainFailure> onFailure,
    required VoidCallback onDismiss,
  }) => Builder(
    builder: (context) =>
        Center(child: Text(context.l10n.subscriptionUnsupported)),
  );
}
