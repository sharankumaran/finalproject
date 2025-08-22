import 'package:finalproject/utilities/constants/colors.dart';
import 'package:finalproject/utilities/helpers/helperr_functions.dart';
import 'package:flutter/material.dart';

class TCIRCULAR_Image extends StatelessWidget {
  const TCIRCULAR_Image({
    super.key,
    this.width = 50,
    this.height = 50,
    this.overlaycolor,
    this.backgroundcolor,
    this.fit = BoxFit.cover,
    required this.image,
    this.isnetworkimage = false,
    required this.padding,
  });

  final double width, height, padding;
  final Color? backgroundcolor;
  final Color? overlaycolor;
  final bool isnetworkimage;
  final String image;
  final BoxFit? fit;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      padding: EdgeInsets.all(padding),
      decoration: BoxDecoration(
        color:
            //if image background null then switch to light and dark mode designnn
            backgroundcolor ??
            (THelperfunctions.isDrakMode(context)
                ? TColors.black
                : TColors.white),
        borderRadius: BorderRadius.circular(100),
      ),
      child: Image(image: AssetImage(image)),
    );
  }
}
