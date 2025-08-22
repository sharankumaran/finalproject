import 'package:finalproject/common/widgets/GRID_PRODUCTS/Grid_layout.dart';
import 'package:finalproject/common/widgets/PRODCUTS_CARDS/product_card_vertical.dart';
import 'package:finalproject/utilities/constants/size.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

class T_SOTABLE_PRODUCTS extends StatelessWidget {
  const T_SOTABLE_PRODUCTS({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        //------dropdown list-----
        DropdownButtonFormField(
          decoration: InputDecoration(prefixIcon: Icon(Iconsax.sort)),

          onChanged: (Value) {},
          items:
              [
                    'Name',
                    'Higher Price',
                    'Lower Price',
                    'Sale',
                    'Newest',
                    'Popularity',
                  ]
                  .map(
                    (option) =>
                        DropdownMenuItem(value: option, child: Text(option)),
                  )
                  .toList(),
        ),
        SizedBox(height: TSizes.spaceBottomSections),
        TGRIDLayoutProducts(
          itemcount: 4,
          itemBuilder: (_, index) => TProductCardVertical(),
        ),
      ],
    );
  }
}
