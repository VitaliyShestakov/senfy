sealed class CompanionBackupEvent {
  const CompanionBackupEvent();
}

final class CompanionBackupExported extends CompanionBackupEvent {
  const CompanionBackupExported();
}

final class CompanionBackupPicked extends CompanionBackupEvent {
  const CompanionBackupPicked();
}

final class CompanionBackupConfirmed extends CompanionBackupEvent {
  const CompanionBackupConfirmed();
}

final class CompanionBackupCancelled extends CompanionBackupEvent {
  const CompanionBackupCancelled();
}
