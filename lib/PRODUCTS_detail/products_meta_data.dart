import 'package:finalproject/PRODUCTS_detail/TITLE_text.dart';
import 'package:finalproject/PRODUCTS_detail/product_PRICE_TEXT.dart';
import 'package:finalproject/common/widgets/BRAND_TITLE_TEXT/brand_text_icon.dart';
import 'package:finalproject/common/widgets/round_container/Round_container.dart';
import 'package:finalproject/utilities/constants/colors.dart';
import 'package:finalproject/utilities/constants/enums.dart';
import 'package:finalproject/utilities/constants/size.dart';
import 'package:flutter/material.dart';

class ProductsMetaData extends StatelessWidget {
  const ProductsMetaData({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        //price&&&&&& saleprice----------
        Row(
          children: [
            //sale tagg-------
            TRoundContainer(
              radius: TSizes.sm,
              bordercolor: Colors.transparent,
              backgroundcolor: TColors.secondary,
              padding: EdgeInsets.symmetric(
                horizontal: TSizes.sm,
                vertical: TSizes.sm,
              ),
              child: Text(
                '25%',
                style: Theme.of(
                  context,
                ).textTheme.labelMedium!.apply(color: Colors.black),
              ),
            ),
            SizedBox(width: TSizes.spaceBottomItems),

            //priceeeeeeeeeeeeee--------
            Text(
              '\$250',
              style: Theme.of(context).textTheme.titleSmall!.apply(
                decoration: TextDecoration.lineThrough,
              ),
            ),
            SizedBox(width: TSizes.spaceBottomItems),
            ProductPriceText(price: '150', islarge: true),
          ],
        ),
        SizedBox(height: 6),

        //------title------
        product_title_text(title: 'Red Sneakers Shoe'),
        //stack status--------
        Row(
          children: [
            product_title_text(title: 'Status'),
            SizedBox(width: 5),
            Text('In Stock', style: Theme.of(context).textTheme.titleSmall),
          ],
        ),

        //brand--------------
        TBRAND_Title_TEXT(title: 'Nike', textsizess: Textsizes.medium),
      ],
    );
  }
}
