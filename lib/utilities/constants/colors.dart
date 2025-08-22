import 'package:flutter/material.dart';

class TColors {
  TColors._();

  //app basic colorssssssss
  static Color primary = Color(0xFF4b68ff);
  static Color secondary = Color(0xFFFFE24B);
  static Color accent = Color(0xFFb0c7ff);

  //gradient colorsssssss
  static Gradient lineargradient = LinearGradient(
    begin: Alignment(0.0, 0.0),
    end: Alignment(0.707, -0.707),
    colors: [Color(0xffff9a9e), Color(0xfffad0c4), Color(0xfffad0c4)],
  );
  //TEXT COLORSSSSSSS
  static Color textprimary = Color(0xFF333333);
  static Color textsecondary = Color(0xFF6C7570);
  static Color textwhite = Colors.white;

  //background colorssssssssssss
  static Color LIGHT = Color(0xFFF6F6F6);
  static Color Dark = Color(0xFF272727);
  static Color Primarybackground = Color(0xFFF3F5FF);

  //BACKGROUND CONTAINER COLORSSSSSSSS
  static Color Lightcontainer = Color(0xFFF6F6F6);
  // ignore: deprecated_member_use
  static Color darkcontainer = Colors.white.withOpacity(0.2);

  //button colorsssssss
  static Color buttonprimary = Color(0xFF4b68ff);
  static Color buttonsecondary = Color(0xFF6C7570);
  static Color buttondisabled = Color(0xFFC4C4C4);

  //BORDER COLORSSSSSSSSSSS
  static Color borderprimary = Color(0xFFD9D9D9);
  static Color bordersecondary = Color(0xFFE6E6E6);

  //ERRO AND VALIDATION COLORSSSSSSSS
  static Color error = Color(0xFFD32F2F);
  static Color success = Color(0xFF388E3C);
  static Color warning = Color(0xFFF57C00);
  static Color info = Color(0xFF1976D2);

  //NEUTRAL SHADESSSSSSS
  static Color black = Color(0xFF232323);
  static Color overdarkgrey = Color(0xFF4F4F4F);
  static Color darkgrey = Color(0xFF939393);
  static Color grey = Color(0xFFE0E0E0);
  static Color softgrey = Color(0xFFF4F4F4);
  static Color lightgrey = Color(0xFFF9F9F9);
  static Color white = Color(0xFFFFFFFF);
}
