
class Tformatexception implements Exception {
  final String message;

  const Tformatexception([
    this.message =
        'An Unexxpeccted format error occured .please Check your Input.',
  ]);

  //create a format excepton from a specifie error message
  factory Tformatexception.frommessage(String message) {
    return Tformatexception(message);
  }

  //get the corresponding error message
  String get formattedmessage => message;
  //create a format exception from a specific error code

  factory Tformatexception.fromcode(String code) {
    switch (code) {
      case 'invalid-email-format':
        return const Tformatexception(
          'the email address format is invalid .please enter a valid email.',
        );
      case 'invalid-phone-number-format':
        return const Tformatexception(
          'the provided phone number format is invalid.please enter a valid number',
        );
      case 'invalid-date-format':
        return const Tformatexception(
          'the date format is invalid.please enter a valid date ',
        );
      case 'invalid-url-format':
        return const Tformatexception(
          'the url format is invalid.please enter a valid url',
        );
      case 'invalid-credit-card-format':
        return const Tformatexception(
          'the credit card format is invalid.please enter a valid credit card number',
        );
    }
    throw 'invalid format exception';
  }
}
