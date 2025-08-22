import 'package:finalproject/PRODUCTS_detail/product_PRICE_TEXT.dart';
import 'package:finalproject/common/styles/shadows.dart';
import 'package:finalproject/common/widgets/BRAND_TITLE_TEXT/brand_text_icon.dart';
import 'package:finalproject/common/widgets/Rounded_Image/Roundeed_image.dart';
import 'package:finalproject/common/widgets/TEXT_styles/text_style.dart';
import 'package:finalproject/common/widgets/favourite_icon/favourite_icon.dart';
import 'package:finalproject/common/widgets/round_container/Round_container.dart';
import 'package:finalproject/utilities/constants/colors.dart';
import 'package:finalproject/utilities/constants/size.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

class ProductCardHorizontal extends StatelessWidget {
  const ProductCardHorizontal({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      //--------------main container box------------
      padding: EdgeInsets.all(1),
      decoration: BoxDecoration(
        boxShadow: [TShadowstyle.horizontalProductPage],
        borderRadius: BorderRadius.circular(TSizes.ProductImageRadius),
        color: Colors.grey.shade200,
      ),
      child: Row(
        children: [
          //thumbnail------------
          TRoundContainer(
            radius: 5,
            bordercolor: Colors.transparent,
            height: 100,
            padding: EdgeInsets.all(TSizes.sm),
            backgroundcolor: Colors.transparent,
            child: Stack(
              children: [
                //-------thumbnail image----------
                SizedBox(
                  child: TROUNDEDImage(
                    applyimageRADIUS: true,
                    backgroundcolor: Colors.transparent,
                    borderradius: 5,
                    image: 'assets/products/shoes.jpg',
                  ),
                ),
                //-------sale tag------
                Positioned(
                  top: 5,
                  child: TRoundContainer(
                    radius: TSizes.md,
                    bordercolor: TColors.LIGHT,
                    backgroundcolor: Colors.yellow.shade300,
                    padding: EdgeInsets.symmetric(
                      horizontal: TSizes.sm,
                      vertical: TSizes.xs,
                    ),
                    child: Text(
                      '25%',
                      style: Theme.of(
                        context,
                      ).textTheme.labelMedium!.apply(color: TColors.black),
                    ),
                  ),
                ),
                //favourite icon-----------------
                Positioned(
                  width: 30,
                  height: 30,
                  top: 0,
                  right: 0,
                  child: TFAVOURITEicon(
                    icon: Iconsax.heart5,
                    backgroundcolor: Colors.grey,
                    color: Colors.red,
                  ),
                ),
              ],
            ),
          ),

          //details----------------
          SizedBox(
            width: 160,
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      TProductTitle(title: 'Green Nike shoe', smallsize: true),

                      TBRAND_Title_TEXT(title: 'Nike'),
                    ],
                  ),
                  Spacer(),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      ProductPriceText(price: '300.0'),
                      // -------add to cart--------
                      Container(
                        decoration: BoxDecoration(
                          color: TColors.Dark,
                          borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(TSizes.cardRadiusMd),
                            bottomRight: Radius.circular(
                              TSizes.ProductImageRadius,
                            ),
                          ),
                        ),
                        child: SizedBox(
                          width: 50,
                          height: 50,
                          child: Icon(Iconsax.add, color: TColors.white),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
