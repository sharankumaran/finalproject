import 'package:flutter/material.dart';

class TRoundContainer extends StatelessWidget {
  const TRoundContainer({
    super.key,
    this.child,
    this.width,
    this.height,
    this.margin,
    this.padding,
    this.backgroundcolor = Colors.white,
    required this.radius,
    required this.bordercolor,
    this.showborder = false,
  });
  final double? width;
  final double? height;
  final double radius;
  final Widget? child;
  final bool showborder;
  final Color bordercolor;
  final Color backgroundcolor;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;
  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      padding: padding,
      margin: margin,
      decoration: BoxDecoration(
        color: backgroundcolor,
        borderRadius: BorderRadius.circular(radius),
        border: showborder ? Border.all(color: bordercolor) : null,
      ),
      child: child,
    );
  }
}
