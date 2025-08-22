import 'package:finalproject/common/widgets/BRAND_CARD/Brands_Showcase.dart';
import 'package:finalproject/common/widgets/GRID_PRODUCTS/Grid_layout.dart';
import 'package:finalproject/common/widgets/PRODCUTS_CARDS/product_card_vertical.dart';
import 'package:finalproject/common/widgets/text_editors/heading_text.dart';
import 'package:finalproject/utilities/constants/size.dart';
import 'package:flutter/material.dart';

class TBrand_Images extends StatelessWidget {
  const TBrand_Images({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      children: [
        Padding(
          padding: EdgeInsets.all(TSizes.defaultspace),
          child: Column(
            children: [
              //brandssssssssssssssssssssss
              TBrandSHOWcase(
                images: [
                  'assets/products/shoes.jpg',
                  'assets/products/—Pngtree—a white shoe with sole_17810484.png',
                  'assets/products/pngwing.com.png',
                ],

                //products-----title--------
              ),
              SizedBox(height: 5),
              TBrandSHOWcase(
                images: [
                  'assets/products/shoes.jpg',
                  'assets/products/—Pngtree—a white shoe with sole_17810484.png',
                  'assets/products/pngwing.com.png',
                ],

                //products-----title--------
              ),
              TsectionTEXTheading(title: 'You Might Like', onPressed: () {}),
              SizedBox(height: TSizes.spaceBottomItems),
              TGRIDLayoutProducts(
                itemcount: 4,
                itemBuilder: (_, index) => TProductCardVertical(),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
