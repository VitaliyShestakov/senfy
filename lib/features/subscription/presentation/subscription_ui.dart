import 'package:flutter/material.dart';

import '../../../core/app_language.dart';
import '../../../core/failures.dart';
import '../../../shared/localization.dart';
import '../domain/subscription.dart';

/// Presentation boundary: SDK objects never enter Bloc events or state.
abstract interface class SubscriptionUi {
  Future<void> configureLanguage(AppLanguage language);

  Widget paywall({
    required String offeringId,
    required VoidCallback onStarted,
    required ValueChanged<SubscriptionActionResult> onFinished,
    required ValueChanged<DomainFailure> onFailure,
    required VoidCallback onDismiss,
  });

  Future<void> presentCustomerCenter();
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

  @override
  Future<void> presentCustomerCenter() async {
    throw const DomainFailure(.subscriptionUnsupported);
  }
}
