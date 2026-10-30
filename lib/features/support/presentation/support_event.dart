sealed class SupportEvent {
  const SupportEvent();
}

final class SupportOpened extends SupportEvent {
  const SupportOpened();
}

final class SupportCooldownElapsed extends SupportEvent {
  const SupportCooldownElapsed();
}

final class SupportEmailChanged extends SupportEvent {
  const SupportEmailChanged(this.email);

  final String email;
}

final class SupportMessageChanged extends SupportEvent {
  const SupportMessageChanged(this.message);

  final String message;
}

final class SupportSendRequested extends SupportEvent {
  const SupportSendRequested();
}
