import 'package:finalproject/PRODUCTS_detail/TITLE_text.dart';
import 'package:finalproject/PRODUCTS_detail/choice_chip.dart';
import 'package:finalproject/PRODUCTS_detail/product_PRICE_TEXT.dart';
import 'package:finalproject/common/widgets/TEXT_styles/text_style.dart';
import 'package:finalproject/common/widgets/round_container/Round_container.dart';
import 'package:finalproject/common/widgets/text_editors/heading_text.dart';
import 'package:finalproject/utilities/constants/colors.dart';
import 'package:finalproject/utilities/constants/size.dart';
import 'package:flutter/material.dart';

class ProductAttribute extends StatelessWidget {
  const ProductAttribute({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        //selected attributes pricing and description-----
        TRoundContainer(
          padding: EdgeInsets.all(TSizes.md),
          radius: 5,
          bordercolor: Colors.transparent,
          backgroundcolor: TColors.darkgrey,
          child: Column(
            children: [
              //title price and stack
              Row(
                children: [
                  TsectionTEXTheading(
                    title: 'Variations',
                    showactionbutton: false,
                  ),
                  SizedBox(width: 4),
                  product_title_text(title: 'Price', smallsize: true),
                  SizedBox(width: 5),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          //actual price--------
                          Text(
                            '\$25',
                            style: Theme.of(context).textTheme.titleSmall!
                                .apply(decoration: TextDecoration.lineThrough),
                          ),
                          SizedBox(width: TSizes.spaceBottomItems),
                          //------sale priceeeeeeeeee
                          ProductPriceText(price: '300'),
                        ],
                      ),
                      // stockkkkkkkk----
                      Row(
                        children: [
                          TProductTitle(title: 'Stock', smallsize: true),

                          Text(
                            'In Stock',
                            style: Theme.of(context).textTheme.titleMedium,
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
              //variation descriptionn----------
              TProductTitle(
                title:
                    'This is the description of the product and it go to the max 4-lines',
                smallsize: true,
                maxlines: 4,
              ),
            ],
          ),
        ),
        SizedBox(height: TSizes.spaceBottomItems),
        // attributes------------------
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TsectionTEXTheading(title: 'Colors', showactionbutton: false),
            SizedBox(height: TSizes.spaceBottomItems / 2),
            Wrap(
              children: [
                TCHOICE_CHIP(
                  selected: true,
                  text: 'green',
                  onSelected: (Value) {},
                ),
                TCHOICE_CHIP(
                  selected: false,
                  text: 'blue',
                  onSelected: (Value) {},
                ),
                TCHOICE_CHIP(
                  selected: false,
                  text: 'red',
                  onSelected: (Value) {},
                ),
              ],
            ),
          ],
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TsectionTEXTheading(title: 'Size', showactionbutton: false),
            SizedBox(height: TSizes.spaceBottomItems / 2),
            Wrap(
              children: [
                TCHOICE_CHIP(selected: true, text: '7', onSelected: (Value) {}),
                TCHOICE_CHIP(
                  selected: false,
                  text: '8',
                  onSelected: (Value) {},
                ),
                TCHOICE_CHIP(
                  selected: false,
                  text: '9',
                  onSelected: (Value) {},
                ),
              ],
            ),
          ],
        ),
      ],
    );
  }
}
