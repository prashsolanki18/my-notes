class AppStrings {
  static const String appName = 'My Notes';
  static const String login = 'Login';
  static const String signup = 'Sign Up';
  static const String logout = 'Logout';
  static const String email = 'Email';
  static const String password = 'Password';
  static const String confirmPassword = 'Confirm Password';
  static const String loginButton = 'Log In';
  static const String signupButton = 'Sign Up';
  static const String noAccount = "Don't have an account? Sign Up";
  static const String haveAccount = "Already have an account? Login";
  static const String notes = 'Notes';
  static const String search = 'Search notes...';
  static const String noNotes = 'No notes found. Create one!';
  static const String createNote = 'Create Note';
  static const String editNote = 'Edit Note';
  static const String title = 'Title';
  static const String content = 'Content';
  static const String save = 'Save';
  static const String delete = 'Delete';
  static const String error = 'Error';
  static const String success = 'Success';
  static const String requiredField = 'This field is required';
  static const String emptyEmail = 'Please enter your email';
  static const String emptyPassword = 'Please enter your password';
  static const String emptyConfirmPassword = 'Please confirm your password';
  static const String invalidEmail = 'Please enter a valid email address';
  static const String passwordTooShort =
      'Password must be at least 8 characters';
  static const String passwordMismatch = 'Passwords do not match';
  static const String emptyTitle = 'Please enter a title';
  static const String emptyContent = 'Please enter some content';
  static const String noteDeleted = 'Note deleted successfully';
  static const String noteSaved = 'Note saved successfully';
  static const String deleteConfirmTitle = 'Delete Note';
  static const String deleteConfirmMessageTemplate =
      'Are you sure you want to delete "{0}"? This action cannot be undone.';
  static const String cancel = 'Cancel';
  static const String deleteButton = 'Delete';

  // Firebase Auth Error Messages - Login
  static const String errorUserNotFound =
      'No account found with this email. Please sign up.';
  static const String errorWrongPassword =
      'Incorrect password. Please try again.';
  static const String errorInvalidEmail = 'Invalid email address format.';
  static const String errorUserDisabled = 'This account has been disabled.';
  static const String errorTooManyRequests =
      'Too many attempts. Please try again later.';
  static const String errorNetworkFailed =
      'Network error. Please check your connection.';
  static const String errorLoginFailed = 'Login failed. Please try again.';
  static const String errorUnexpected = 'An unexpected error occurred.';

  // Firebase Auth Error Messages - Signup
  static const String errorEmailInUse =
      'This email is already registered. Please login.';
  static const String errorOperationNotAllowed =
      'Email/password accounts are not enabled.';
  static const String errorWeakPassword =
      'Password is too weak. Please use a stronger password.';
  static const String errorSignupFailed = 'Signup failed. Please try again.';

  // Other Errors
  static const String errorUserNotFoundInternal = 'User not found';
}
