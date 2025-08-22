import 'package:finalproject/PRODUCTS_detail/product_detail.dart';
import 'package:finalproject/common/styles/shadows.dart';
import 'package:finalproject/common/widgets/BRAND_TITLE_TEXT/brand_text_icon.dart';

import 'package:finalproject/common/widgets/Rounded_Image/Roundeed_image.dart';
import 'package:finalproject/common/widgets/TEXT_styles/text_style.dart';
import 'package:finalproject/common/widgets/favourite_icon/favourite_icon.dart';
import 'package:finalproject/common/widgets/round_container/Round_container.dart';
import 'package:finalproject/utilities/constants/colors.dart';
import 'package:finalproject/utilities/constants/size.dart';
import 'package:finalproject/utilities/helpers/helperr_functions.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

class TProductCardVertical extends StatelessWidget {
  const TProductCardVertical({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = THelperfunctions.isDrakMode(context);
    return GestureDetector(
      onTap: () => Get.to(ProductDetail()),
      child: Container(
        width: 280,
        padding: EdgeInsets.all(1),
        decoration: BoxDecoration(
          boxShadow: [TShadowstyle.verticalProductShadow],
          borderRadius: BorderRadius.circular(TSizes.ProductImageRadius),
          color: dark ? TColors.darkgrey : TColors.white,
        ),
        child: Column(
          children: [
            //thumbnail -----------favouriteeee buttonnnnnnn,---------
            //discount tagggggggggggg
            TRoundContainer(
              radius: TSizes.cardRadiusMd,
              bordercolor: Colors.black,
              height: 200,
              padding: EdgeInsets.all(TSizes.sm),
              backgroundcolor: dark ? TColors.Dark : TColors.LIGHT,
              child: Stack(
                children: [
                  Center(
                    child: TROUNDEDImage(
                      // ---------THUMBNAIL IMAGE----------------
                      backgroundcolor: Colors.transparent,
                      borderradius: TSizes.cardRadiusMd,
                      image: 'assets/products/shoes.jpg',
                    ),
                  ),
                  //------------SALE TAGGGGGGGGG-------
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
                    width: 35,
                    height: 35,
                    top: 0,
                    right: 0,
                    child: TFAVOURITEicon(
                      icon: Iconsax.heart5,
                      color: Colors.red,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 5),
            //------------detailsssssssss----------------
            Padding(
              padding: EdgeInsets.only(left: TSizes.sm),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TProductTitle(
                    title: 'Adidas Sneakers',
                    textAlign: TextAlign.left,
                    smallsize: true,
                  ),
                  SizedBox(height: 6),
                  TBRAND_Title_TEXT(title: 'Adidas'),
                ],
              ),
            ),
            Spacer(),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                //priceeeeeeeeeeeeeeeee
                Text(
                  '\$40.5',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.headlineSmall,
                ),

                // --------------add icon------------------
                Container(
                  decoration: BoxDecoration(
                    color: TColors.Dark,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(TSizes.cardRadiusMd),
                      bottomRight: Radius.circular(TSizes.ProductImageRadius),
                    ),
                  ),
                  child: SizedBox(
                    width: 40,
                    height: 40,
                    child: Icon(Iconsax.add, color: TColors.white),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
