import 'package:intl/intl.dart';

class TFormatter {
  static String formatdate(DateTime? date) {
    date ??= DateTime.now();
    return DateFormat('dd-MMM-yyyy').format(date);
  }

  static String formatCurrency(double amount) {
    return NumberFormat.currency(locale: 'en_ind', symbol: '\$').format(amount);
  }

  static String formatPhoneNumber(String phonenumber) {
    if (phonenumber.length == 10) {
      return '(${phonenumber.substring(0, 3)}) ${phonenumber.substring(3, 6)} ${phonenumber.substring(6)}';
    } else if (phonenumber.length == 11) {
      return '(${phonenumber.substring(0, 4)})${phonenumber.substring(4, 7)}${phonenumber.substring(7)}';
    }
    //add more custom phone number formatting logic for different format if needed
    return phonenumber;
  }

  //not fully tested
  static String internationalPhoneNumber(String phoneNumber) {
    //remove any non-digit characters from phone number
    var digitsonly = phoneNumber.replaceAll(RegExp(r'\D'), '');
    //extract the country code from digits only
    String countrycode = '+${digitsonly.substring(0, 2)}';
    digitsonly = digitsonly.substring(2);
    return phoneNumber;
  }
}
