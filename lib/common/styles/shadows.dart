import 'package:finalproject/utilities/constants/colors.dart';
import 'package:flutter/material.dart';

class TShadowstyle {
  static final verticalProductShadow = BoxShadow(
    color: TColors.darkgrey.withOpacity(0.1),
    blurRadius: 50,
    spreadRadius: 6,
    offset: Offset(0, 2),
  );

  static final horizontalProductPage = BoxShadow(
    color: TColors.darkgrey.withOpacity(0.1),
    blurRadius: 50,
    spreadRadius: 7,
    offset: Offset(0, 2),
  );
}
