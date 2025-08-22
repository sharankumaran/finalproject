import 'package:finalproject/common/widgets/BRAND_TITLE_TEXT/brand_text_icon.dart';
import 'package:finalproject/common/widgets/Rounded_Image/Roundeed_image.dart';
import 'package:finalproject/common/widgets/TEXT_styles/text_style.dart';
import 'package:finalproject/utilities/constants/size.dart';
import 'package:flutter/material.dart';

class T_CART_ITEMlist extends StatelessWidget {
  const T_CART_ITEMlist({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        //---------image---------
        Expanded(
          flex: 3,
          child: TROUNDEDImage(
            width: 50,
            height: 50,
            padding: EdgeInsets.all(TSizes.sm),
            backgroundcolor: Colors.grey.shade300,
            borderradius: 5,
            image: 'assets/products/Daco_4111795.png',
          ),
        ),
        SizedBox(width: TSizes.spaceBottomItems),
        //----title,,,,,price,,,,,sizeeeeeeee
        Expanded(
          flex: 7,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TBRAND_Title_TEXT(title: 'Nike'),
              TProductTitle(title: 'Red Shoe', maxlines: 1),

              //attributesssssssss------
              Text.rich(
                TextSpan(
                  children: [
                    TextSpan(
                      text: 'color',
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                    TextSpan(
                      text: 'Green',
                      style: Theme.of(context).textTheme.bodyLarge,
                    ),

                    TextSpan(
                      text: 'Size',
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                    TextSpan(
                      text: '8',
                      style: Theme.of(context).textTheme.bodyLarge,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
