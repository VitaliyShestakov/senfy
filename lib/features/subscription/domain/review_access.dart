abstract interface class ReviewAccessController {
  Future<void> activateReviewAccess(String code);

  Future<void> checkReviewAccess();

  Future<void> disconnectReviewAccess();
}

abstract interface class ReviewAccessPreferences {
  Future<String?> readCode();

  Future<void> saveCode(String code);

  Future<void> clearCode();
}
