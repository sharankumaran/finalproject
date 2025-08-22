import 'package:finalproject/utilities/constants/size.dart';
import 'package:flutter/material.dart';

class TimageSLIDER extends StatelessWidget {
  const TimageSLIDER({
    super.key,
    required this.image,
    this.border,
    this.applyimageRadius = true,
    this.backgroundcolor,
    this.fit = BoxFit.contain,
    this.height,
    this.width,
    this.isnetworkimage = false,
    this.onpressed,
    this.padding,
  });
  final double? width, height;
  final String image;
  final bool applyimageRadius;
  final BoxBorder? border;
  final Color? backgroundcolor;
  final BoxFit fit;
  final EdgeInsetsGeometry? padding;
  final bool isnetworkimage;
  final VoidCallback? onpressed;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onpressed,
      child: Container(
        width: width,
        height: height,
        padding: padding,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(TSizes.md),
          border: border,
        ),
        child: ClipRRect(
          borderRadius:
              applyimageRadius
                  ? BorderRadius.circular(TSizes.md)
                  : BorderRadius.zero,
          child: Image(image: AssetImage(image), fit: fit),
        ),
      ),
    );
  }
}
