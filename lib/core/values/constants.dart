class Constants {
  static const String notesCollection = 'notes';
  static const String usersCollection = 'users';

  // Firestore field names
  static const String fieldUserId = 'user_id';
  static const String fieldTitle = 'title';
  static const String fieldContent = 'content';
  static const String fieldCreatedAt = 'created_at';
  static const String fieldUpdatedAt = 'updated_at';

  // Firebase Auth Error Codes
  static const String authErrorUserNotFound = 'user-not-found';
  static const String authErrorWrongPassword = 'wrong-password';
  static const String authErrorInvalidEmail = 'invalid-email';
  static const String authErrorUserDisabled = 'user-disabled';
  static const String authErrorTooManyRequests = 'too-many-requests';
  static const String authErrorNetworkFailed = 'network-request-failed';
  static const String authErrorEmailInUse = 'email-already-in-use';
  static const String authErrorOperationNotAllowed = 'operation-not-allowed';
  static const String authErrorWeakPassword = 'weak-password';
}
