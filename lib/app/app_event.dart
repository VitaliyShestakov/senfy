import 'package:senfy/features/ledger/domain/ledger.dart';
import 'package:senfy/features/subscription/domain/subscription.dart';

sealed class AppEvent {
  const AppEvent();
}

class AppStarted extends AppEvent {
  const AppStarted();
}

class AppLedgerChanged extends AppEvent {
  const AppLedgerChanged(this.ledger);

  final Ledger ledger;
}

class AppLoadFailed extends AppEvent {
  const AppLoadFailed(this.error);

  final Object error;
}

class AppPaywallPresented extends AppEvent {
  const AppPaywallPresented();
}

class AppPaywallDismissed extends AppEvent {
  const AppPaywallDismissed();
}

class AppSubscriptionChanged extends AppEvent {
  const AppSubscriptionChanged(this.status);

  final PremiumStatus status;
}

final class AppStartupSubscriptionUnavailable extends AppEvent {
  const AppStartupSubscriptionUnavailable();
}
