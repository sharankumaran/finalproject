import 'package:flutter/material.dart';

class TCircularContainer extends StatelessWidget {
  final double? width;
  final double? height;
  final double? radius;
  final double? padding;
  final Widget? child;
  final Color backgroundcolor;
  final EdgeInsets? margin;

  const TCircularContainer({
    super.key,
    this.backgroundcolor = Colors.white,
    this.child,
    this.height = 400,
    this.padding = 0,
    this.radius = 400,
    this.width = 400,
    this.margin,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(0),
      child: Stack(
        children: [
          Container(
            width: width,
            height: height,
            margin: margin,
            padding: EdgeInsets.all(padding!),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(radius!),
              color: backgroundcolor,
            ),
          ),
        ],
      ),
    );
  }
}
