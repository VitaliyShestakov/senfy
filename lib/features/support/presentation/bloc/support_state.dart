import 'package:cashify/features/support/domain/support_repository.dart';

enum SupportStatus { editing, sending, accepted }

enum SupportAvailability { checking, retrying, ready, unavailable }

class SupportState {
  const SupportState({
    this.email = '',
    this.message = '',
    this.status = .editing,
    this.failure,
    this.availability = .checking,
    this.nextAllowedAt,
  });

  final String email;
  final String message;
  final SupportStatus status;
  final SupportFailure? failure;
  final SupportAvailability availability;
  final DateTime? nextAllowedAt;

  bool get canSend =>
      status == .editing &&
      availability == .ready &&
      nextAllowedAt == null &&
      email.trim().isNotEmpty &&
      message.trim().isNotEmpty;

  SupportState copyWith({
    String? email,
    String? message,
    SupportStatus? status,
    SupportFailure? failure,
    SupportAvailability? availability,
    DateTime? nextAllowedAt,
    bool clearCooldown = false,
  }) => SupportState(
    email: email ?? this.email,
    message: message ?? this.message,
    status: status ?? this.status,
    failure: failure,
    availability: availability ?? this.availability,
    nextAllowedAt: clearCooldown ? null : nextAllowedAt ?? this.nextAllowedAt,
  );
}
