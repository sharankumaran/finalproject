import 'package:flutter/material.dart';

class TCheckBoxTheme {
  TCheckBoxTheme._();

  static CheckboxThemeData LightCheckBoxTheme = CheckboxThemeData(
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
    // ignore: deprecated_member_use
    checkColor: MaterialStateProperty.resolveWith((states) {
      // ignore: deprecated_member_use
      if (states.contains(MaterialState.selected)) {
        return Colors.white;
      } else {
        return Colors.black;
      }
    }),
    // ignore: deprecated_member_use
    fillColor: MaterialStateProperty.resolveWith((states) {
      // ignore: deprecated_member_use
      if (states.contains(MaterialState.selected)) {
        return Colors.blue;
      } else {
        return Colors.transparent;
      }
    }),
  );

  ////dark checkbar themeeeeeeeeeeeeee

  static CheckboxThemeData DarkCheckBoxTheme = CheckboxThemeData(
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
    // ignore: deprecated_member_use
    checkColor: MaterialStateProperty.resolveWith((states) {
      // ignore: deprecated_member_use
      if (states.contains(MaterialState.selected)) {
        return Colors.white;
      } else {
        return Colors.black;
      }
    }),
    // ignore: deprecated_member_use
    fillColor: MaterialStateProperty.resolveWith((states) {
      // ignore: deprecated_member_use
      if (states.contains(MaterialState.selected)) {
        return Colors.blue;
      } else {
        return Colors.transparent;
      }
    }),
  );
}
