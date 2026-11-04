abstract interface class ReviewAccessController {
  Future<void> activateReviewAccess(String code);

  Future<void> checkReviewAccess();

  Future<void> disconnectReviewAccess();
}

enum ReviewAccessActivation { pending, confirmed }

abstract interface class ReviewAccessPreferences {
  Future<String?> readPreviousUserId();

  Future<void> savePreviousUserId(String userId);

  Future<ReviewAccessActivation> readActivation();

  Future<void> saveActivation(ReviewAccessActivation activation);

  Future<void> clearPreviousUserId();
}
