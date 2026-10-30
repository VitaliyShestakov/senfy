enum SupportFailure {
  invalidEmail,
  invalidMessage,
  network,
  rateLimited,
  unavailable,
}

abstract final class SupportReplyEmail {
  static const maxLength = 254;

  static bool isValid(String value) {
    final email = value.trim();
    return email.length <= maxLength &&
        RegExp(r'^[^@\s<>]+@[^@\s<>]+\.[^@\s<>]+$').hasMatch(email);
  }
}

class SupportException implements Exception {
  const SupportException(this.failure, {this.nextAllowedAt});

  final SupportFailure failure;
  final DateTime? nextAllowedAt;
}

abstract interface class SupportRepository {
  static const maxMessageLength = 2000;
  static const minimumInterval = Duration(minutes: 10);

  Future<DateTime?> nextAllowedSendAt();

  /// Completes only after the server commits the request to Firestore.
  Future<void> sendMessage({required String email, required String message});
}

class UnavailableSupportRepository implements SupportRepository {
  const UnavailableSupportRepository();

  @override
  Future<DateTime?> nextAllowedSendAt() async {
    throw const SupportException(.unavailable);
  }

  @override
  Future<void> sendMessage({
    required String email,
    required String message,
  }) async {
    throw const SupportException(.unavailable);
  }
}
