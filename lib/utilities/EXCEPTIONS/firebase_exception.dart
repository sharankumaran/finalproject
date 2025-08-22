class Tfirebaseexception implements Exception {
  // the error code with exception
  final String code;

  Tfirebaseexception(this.code);

  String get message {
    switch (code) {
      case 'unknown':
        return 'an unknown firebase error occured.please try again';
      case 'invalid-custom-token':
        return 'the custom token format is incorrect.please check your custom token';
      case 'custom-token-mismatch':
        return 'the custom token corresponds to a different audience';
      case 'user-disabled':
        return 'the user account has been disabled';
      case 'user-not-found':
        return 'no user found for the given email or uid';
      case 'invalid-email':
        return 'the email address provided is invalid.please enter a valid email';
      case 'email-already-in-use':
        return 'the email address is already registered.please use a different email';
      case 'wrong-password':
        return 'incorrect password.please check your password and try again';
      case 'weak-password':
        return 'the password is too weam.please choose a strong password';
      case 'provider-already-linked':
        return 'the account is already linked with another provider';
      case 'operation-not-allowed':
        return 'this operation is not allowed.contact support assistance';
      case 'invalid-credential':
        return 'the supplied credential is malformed or has expired';
      case 'invalid-verification-code':
        return 'invalid verification code.please enter a valid code';
      case 'invalid-verification-id':
        return 'invalid verification id .please request a new verification code';
      case 'captcha-check-failed':
        return 'the recaptcha response is invalid.please try again';
      case 'app-not-authorized':
        return 'the app is not authorized to use firebase authentication the provided api key';
      case 'keychain-error':
        return 'a keychain error occured.please check the keychain and try again';
    }
    return message;
  }
}
