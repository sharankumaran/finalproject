import 'package:intl/intl.dart';

class TFormatter {
  static String formatDate(DateTime? date) {
    date ??= DateTime.now();
    return DateFormat('dd-MMM-yyyy').format(date);
  }

  static String formatCurrency(double amount) {
    return NumberFormat.currency(locale: 'en_US', symbol: '\$').format(amount);
  }

  static String formatPhoneNumber(String phonenumber) {
    //assuming a 10-digit us phone number formate:(123)456-789
    if (phonenumber.length == 10) {
      return '(${phonenumber.substring(0, 3)}${phonenumber.substring(3, 6)}${phonenumber.substring(6)})';
    } else if (phonenumber.length == 11) {
      return '(${phonenumber.substring(0, 4)}${phonenumber.substring(4, 7)}${phonenumber.substring(7)})';
    }
    //add more custom phone number formatting logic for differenet formats if needed
    return phonenumber;
  }

  //not fully testeddddddd
  static Future<String> internationalFormatPhoneNumber(
    String phonenumber,
  ) async {
    //remove any non-digit characters from phone numbers
    var digitsOnly = phonenumber.replaceAll(RegExp(r'\D'), '');
    //extract the country code from digit only
    String countryCode = '+${digitsOnly.substring(0, 2)}';
    digitsOnly = digitsOnly.substring(2);
    //add remaining digits with proper formattingggg
    final formattedNumber = StringBuffer();
    formattedNumber.write('($countryCode)');
    int i = 0;
    while (i < digitsOnly.length) {
      int grouplength = 2;
      if (i == 0 && countryCode == '+1') {
        grouplength = 3;
      }
      int end = i + grouplength;
      formattedNumber.write(digitsOnly.substring(i, end));

      if (end < digitsOnly.length) {
        formattedNumber.write('');
      }
      i = end;
    }
    return formattedNumber.toString();
  }
}
