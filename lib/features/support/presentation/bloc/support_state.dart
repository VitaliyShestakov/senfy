import 'package:cashify/features/support/domain/support_repository.dart';

enum SupportStatus { editing, sending, accepted }

class SupportState {
  const SupportState({
    this.email = '',
    this.message = '',
    this.status = .editing,
    this.failure,
    this.checkingLimit = true,
    this.nextAllowedAt,
  });

  final String email;
  final String message;
  final SupportStatus status;
  final SupportFailure? failure;
  final bool checkingLimit;
  final DateTime? nextAllowedAt;

  bool get canSend =>
      status == .editing &&
      !checkingLimit &&
      nextAllowedAt == null &&
      email.trim().isNotEmpty &&
      message.trim().isNotEmpty;

  SupportState copyWith({
    String? email,
    String? message,
    SupportStatus? status,
    SupportFailure? failure,
    bool? checkingLimit,
    DateTime? nextAllowedAt,
    bool clearCooldown = false,
  }) => SupportState(
    email: email ?? this.email,
    message: message ?? this.message,
    status: status ?? this.status,
    failure: failure,
    checkingLimit: checkingLimit ?? this.checkingLimit,
    nextAllowedAt: clearCooldown ? null : nextAllowedAt ?? this.nextAllowedAt,
  );
}
