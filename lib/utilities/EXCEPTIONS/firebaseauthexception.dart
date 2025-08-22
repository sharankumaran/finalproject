
class Tfirebaseauthexception implements Exception {
  // the error code associated with exception

  final String code;
  Tfirebaseauthexception(this.code);

  //get the corresponding error message based on error code

  String get message {
    switch (code) {
      case 'email-already-in-use':
        return 'the email is already registered.please use a different email';
      case 'invalid-email':
        return 'the email address provided is invalid.please enter a valid email';
      case 'weak-password':
        return 'the password is too weak.please choose a strong password';
      case 'user-disabled':
        return 'this user account has been disabled.please contact suppourt for assistance';
      case 'user-not-found':
        return 'invalid login-details.user not found';
      case 'wrong-password':
        return 'incorrect password.please check your password and try again';
      case 'invalid-verification-code':
        return 'invalid verifiation code.please enter a valid code';
      case 'invalid-verification-id':
        return 'invalid verification id.please request a new verification code';
      case 'quota-exceeded':
        return 'quota exceeded .please ty again later';
      case 'email-already-exists':
        return 'the email address already exists.please use a different email';
      case 'provider-already-linked':
        return 'the account is already linked with another provider';
      case 'requires-recent-login':
        return 'this operator is sensitive and requires recent authentication.please login in again';
      case 'credential-already-in-use':
        return 'this credential is already associated with a different user account';
      case 'user-mismatch':
        return 'the supplied credentials do not correspond to the previously signed in user';
    }
    // ignore: recursive_getters
    return message;
  }
}
