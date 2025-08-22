import 'package:finalproject/Cart_SCREEN/cart_items.dart';
import 'package:finalproject/PRODUCTS_detail/product_PRICE_TEXT.dart';
import 'package:finalproject/utilities/constants/colors.dart';
import 'package:finalproject/utilities/constants/size.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

class CartListItems extends StatelessWidget {
  const CartListItems({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      shrinkWrap: true,
      separatorBuilder: (_, __) => SizedBox(height: TSizes.spaceBottomSections),

      itemCount: 2,
      itemBuilder:
          (_, index) => Column(
            children: [
              T_CART_ITEMlist(),
              SizedBox(height: TSizes.spaceBottomItems),
              Row(
                children: [
                  //-------add remove button--------------
                  Container(
                    width: 35,
                    height: 35,

                    decoration: BoxDecoration(
                      color: Colors.blueGrey,
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Icon(Iconsax.minus, color: Colors.white),
                  ),
                  SizedBox(width: TSizes.spaceBottomItems),
                  Text('2', style: Theme.of(context).textTheme.titleMedium),
                  SizedBox(width: TSizes.spaceBottomItems),
                  Container(
                    width: 35,
                    height: 35,
                    decoration: BoxDecoration(
                      color: TColors.primary,
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Icon(Iconsax.add, color: Colors.white),
                  ),
                  SizedBox(width: TSizes.spaceBottomItems),
                  ProductPriceText(price: '300'),
                ],
              ),
            ],
          ),
    );
  }
}
