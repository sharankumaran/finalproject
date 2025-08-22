import 'package:finalproject/common/widgets/BRAND_CARD/brand_card.dart';
import 'package:finalproject/common/widgets/round_container/Round_container.dart';
import 'package:finalproject/utilities/constants/colors.dart';
import 'package:finalproject/utilities/constants/size.dart';
import 'package:finalproject/utilities/helpers/helperr_functions.dart';
import 'package:flutter/material.dart';

class TBrandSHOWcase extends StatelessWidget {
  const TBrandSHOWcase({super.key, required this.images});
  final List<String> images;
  @override
  Widget build(BuildContext context) {
    return TRoundContainer(
      showborder: true,
      radius: 6,
      bordercolor: TColors.darkgrey,
      backgroundcolor: Colors.transparent,
      margin: EdgeInsets.only(bottom: TSizes.spaceBottomItems),
      child: Column(
        children: [
          //brand with product count
          TBRAND_Card(showborder: true),
          //brand top 3 product imagesssss
          Row(
            children:
                images
                    .map((image) => BrandProductImageWidget(image, context))
                    .toList(),

            //imagesssssss
          ),
        ],
      ),
    );
  }
}

Widget BrandProductImageWidget(String image, context) {
  return Expanded(
    child: TRoundContainer(
      radius: 5,
      bordercolor: Colors.grey,
      height: 100,
      padding: EdgeInsets.all(TSizes.md),
      margin: EdgeInsets.only(right: TSizes.sm),
      backgroundcolor:
          THelperfunctions.isDrakMode(context)
              ? TColors.darkgrey
              : TColors.LIGHT,
      child: Image(image: AssetImage(image)),
    ),
  );
}
