import 'package:finalproject/common/widgets/GRID_PRODUCTS/Grid_layout.dart';
import 'package:finalproject/common/widgets/PRODCUTS_CARDS/product_card_vertical.dart';
import 'package:finalproject/common/widgets/app_bar/Tapp_bar.dart';
import 'package:finalproject/features/shop/screens/home_screen/home_screen.dart';
import 'package:finalproject/utilities/constants/size.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

class FavouriteScreen extends StatelessWidget {
  const FavouriteScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: TAppBar(
        title: Text(
          'Favourites',
          style: Theme.of(
            context,
          ).textTheme.headlineMedium!.apply(color: Colors.black),
        ),
        actions: [
          IconButton(
            onPressed: () => Get.to(HomeScreen()),
            icon: Icon(Iconsax.add, color: Colors.redAccent),
            iconSize: 40,
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(TSizes.defaultspace),
          child: Column(
            children: [
              TGRIDLayoutProducts(
                itemcount: 2,
                itemBuilder: (_, index) => TProductCardVertical(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
