import 'package:cached_network_image/cached_network_image.dart';
import 'package:finalproject/shimmer.dart';
import 'package:flutter/material.dart';

class TROUNDEDImage extends StatelessWidget {
  const TROUNDEDImage({
    super.key,
    this.border,
    this.applyimageRADIUS = true,
    required this.backgroundcolor,
    required this.borderradius,
    this.fit,
    this.height,
    required this.image,
    this.isnetworkimage = false,
    this.onpressed,
    this.padding,
    this.width,
  });
  final double? width, height;
  final String image;
  final bool applyimageRADIUS;
  final BoxBorder? border;
  final Color backgroundcolor;
  final BoxFit? fit;
  final EdgeInsetsGeometry? padding;
  final bool isnetworkimage;
  final VoidCallback? onpressed;
  final double borderradius;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onpressed,
      child: Container(
        width: width,
        height: height,
        padding: padding,
        decoration: BoxDecoration(
          border: border,
          color: backgroundcolor,
          borderRadius: BorderRadius.circular(borderradius),
        ),
        child: ClipRRect(
          borderRadius:
              applyimageRADIUS
                  ? BorderRadius.circular(borderradius)
                  : BorderRadius.zero,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(100),
            child: Center(
              child:
                  isnetworkimage
                      ? CachedNetworkImage(
                        imageUrl: image,
                        fit: fit,
                        progressIndicatorBuilder:
                            (context, url, downloadProgress) =>
                                TshimmerEffect(width: 60, height: 60),
                        errorWidget: (context, url, error) => Icon(Icons.error),
                      )
                      : Image(fit: fit, image: AssetImage(image)),
            ),
          ),
        ),
      ),
    );
  }
}
