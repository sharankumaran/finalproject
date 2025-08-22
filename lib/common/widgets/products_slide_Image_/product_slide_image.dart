import 'package:finalproject/common/widgets/Rounded_Image/Roundeed_image.dart';
import 'package:finalproject/common/widgets/app_bar/Tapp_bar.dart';
import 'package:finalproject/common/widgets/curvedEDgesWIDGET/curvededges_widget.dart';
import 'package:finalproject/common/widgets/favourite_icon/favourite_icon.dart';
import 'package:finalproject/utilities/constants/colors.dart';
import 'package:finalproject/utilities/constants/size.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

class T_PRODUCT_IMAGE_SLIDER extends StatelessWidget {
  const T_PRODUCT_IMAGE_SLIDER({super.key});

  @override
  Widget build(BuildContext context) {
    return TCurveEdgesWidget(
      child: Container(
        child: Stack(
          children: [
            //main imageeeeeee----
            SizedBox(
              height: 300,
              child: Padding(
                padding: EdgeInsets.all(TSizes.ProductImageRadius),
                child: Center(
                  child: Image(
                    height: 300,
                    width: 300,
                    image: AssetImage(
                      'assets/products/shoes-png-adidas-shoes-png-picture-png-image-1500.png',
                    ),
                  ),
                ),
              ),
            ),

            //image slider-------------
            Positioned(
              right: 0,
              left: TSizes.defaultspace,
              bottom: 20,
              child: SizedBox(
                height: 80,
                child: ListView.separated(
                  physics: AlwaysScrollableScrollPhysics(),
                  shrinkWrap: true,
                  scrollDirection: Axis.horizontal,
                  itemCount: 6,
                  separatorBuilder:
                      (_, __) => SizedBox(width: TSizes.spaceBottomItems),
                  itemBuilder:
                      (_, index) => TROUNDEDImage(
                        width: 80,

                        backgroundcolor: Colors.transparent,
                        borderradius: 10,
                        image: 'assets/products/shoes.jpg',
                        border: Border.all(color: TColors.primary),
                        padding: EdgeInsets.all(TSizes.sm),
                      ),
                ),
              ),
            ),

            //---------app bar---------
            TAppBar(
              showbackarrow: true,
              actions: [
                TFAVOURITEicon(icon: Iconsax.heart5, color: Colors.red),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
