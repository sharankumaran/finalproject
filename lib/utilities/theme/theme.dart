import 'package:finalproject/utilities/theme/appbar_theme.dart';
import 'package:finalproject/utilities/theme/bottom_sheet.dart';
import 'package:finalproject/utilities/theme/checkbar_theme.dart';
import 'package:finalproject/utilities/theme/chip_theme.dart';
import 'package:finalproject/utilities/theme/elevated_button_theme.dart';
import 'package:finalproject/utilities/theme/text_theme.dart';
import 'package:finalproject/utilities/theme/textfield_theme.dart';
import 'package:flutter/material.dart';

class TAppTheme {
  TAppTheme._();
  static ThemeData lighttheme = ThemeData(
    useMaterial3: true,
    fontFamily: 'poppins',
    brightness: Brightness.light,
    primaryColor: Colors.blue,
    scaffoldBackgroundColor: Colors.white,
    textTheme: TTextTheme.lightTEXTtheme,
    elevatedButtonTheme: TElevatedbuttonTheme.LightElevatedbuttonTheme,
    chipTheme: TChipTheme.LightChipTheme,
    appBarTheme: TAppBarTheme.lightappbartheme,
    checkboxTheme: TCheckBoxTheme.LightCheckBoxTheme,
    bottomSheetTheme: TBottomSheetTheme.Lightbottomsheettheme,
    inputDecorationTheme: TTextFieldtheme.LightInputDecorationTheme,
  );
  static ThemeData darktheme = ThemeData(
    useMaterial3: true,
    fontFamily: 'poppins',
    brightness: Brightness.dark,
    primaryColor: Colors.blue,
    scaffoldBackgroundColor: Colors.black,
    textTheme: TTextTheme.darkTEXTtheme,
    elevatedButtonTheme: TElevatedbuttonTheme.DarkElevatedButtonTheme,
  );
}
