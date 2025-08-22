class TValidation {
  //empty text validation-----
  static String? validateEmptyText(String? fieldname, String? value) {
    if (value == null || value.isEmpty) {
      return '$fieldname is required.';
    }
    return null;
  }

  static String? validateEMAIL(String? value) {
    if (value == null || value.isEmpty) {
      return 'Email Is Required';
    }
    //regular expression for mail validation
    final emailRegExp = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    if (!emailRegExp.hasMatch(value)) {
      return 'Invalid Email Address';
    }
    return null;
  }

  static String? validatePASSWORD(String? value) {
    if (value == null || value.isEmpty) {
      return 'Password is Required';
    }
    //check for minimum password lengthhhhhhhhhh
    if (value.length < 6) {
      return 'Password must be AtLeast 6 characters long';
    }
    //check for uppercase letters
    if (!value.contains(RegExp(r'[A-Z]'))) {
      return 'Password must contain AtLeast One UpperCase Letter';
    }
    //check for numbersssssssss
    if (!value.contains(RegExp(r'[0-9]'))) {
      return 'Password must Contain AtLeast One Number';
    }
    //check for special charactersssssssssssss
    if (!value.contains(RegExp(r'[!@#$%^&*(),.?":{}|<>]'))) {
      return 'Password must Contain AtLeast one Special Character';
    }
    return null;
  }

  static String? validatePhoneNumber(String? value) {
    if (value == null || value.isEmpty) {
      return 'Phone Number is Required';
    }
    //regular expression for phone number validation(assuming a 10-digit us phone number format)
    final phoneRegExp = RegExp(r'^\d{10}$');
    if (!phoneRegExp.hasMatch(value)) {
      return 'Invalid Phone number format (10 digits required)';
    }
    return null;
  }
}
