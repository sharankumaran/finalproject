import 'package:finalproject/Cart_SCREEN/Cart_Screen.dart';
import 'package:finalproject/utilities/constants/colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class TCartCounterICON extends StatelessWidget {
  const TCartCounterICON({
    super.key,
    required this.iconcolor,
    required this.onpressed,
    required this.icons,
    this.width,
    this.height,
    this.colors,
  });
  final VoidCallback onpressed;
  final Color? iconcolor;
  final IconData icons;
  final double? width, height;
  final Color? colors;
  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        IconButton(
          iconSize: 28,
          color: Colors.black,
          onPressed: () => Get.to(() => TCart_Screen()),
          icon: Icon(icons),
        ),
        Positioned(
          right: 0,
          child: Container(
            width: width,
            height: height,
            decoration: BoxDecoration(
              color: TColors.black,
              borderRadius: BorderRadius.circular(100),
            ),
            child: Center(
              child: Text(
                '2',
                style: Theme.of(
                  context,
                ).textTheme.labelMedium!.apply(color: TColors.white),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
