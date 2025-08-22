import 'package:finalproject/VIEW_ALL_PRODUCTS/View_ALL_Products.dart';
import 'package:finalproject/common/widgets/BANNER_SLIDER.dart';
import 'package:finalproject/common/widgets/GRID_PRODUCTS/Grid_layout.dart';
import 'package:finalproject/common/widgets/HOME_CATEGROIES/home_categories.dart';
import 'package:finalproject/common/widgets/HOMEappbar/home_appbar.dart';
import 'package:finalproject/common/widgets/PRODCUTS_CARDS/product_card_vertical.dart';
import 'package:finalproject/common/widgets/Primaryheader_container.dart/primary_header.dart';

import 'package:finalproject/common/widgets/seach_barSHAPES/search_shape.dart';
import 'package:finalproject/common/widgets/text_editors/heading_text.dart';
import 'package:finalproject/utilities/constants/size.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            //---------header----------------
            TPrimaryHeaderContainer(
              child: Column(
                children: [
                  //------apppp barrrrrrrrrrrrrrrrrr---------
                  THOMEAPPbar(),

                  //-----------search barrrrrrrrrrrrrrrrrrrr-------------
                  TSEARCHBAR(
                    text: 'Search In Store',
                    icons: (Iconsax.search_normal_1),
                    padding: EdgeInsets.all(20),
                  ),
                  SizedBox(height: 3),

                  //main categoriesss filessssssssssss
                  Padding(
                    padding: EdgeInsets.only(left: TSizes.defaultspace),
                    child: Column(
                      children: [
                        //headingsssssssssssssssssssssss
                        TsectionTEXTheading(
                          title: 'Popular Categories',
                          textcolor: Colors.white,
                        ),

                        //categoriessssssssssssssssssss
                        THOMECATEGORIES(),
                      ],
                    ),
                  ),
                  SizedBox(height: TSizes.spaceBottomItems),
                ],
              ),
            ),
            //body of the pageeeeeeeeeeeeeeee

            //banner sliderrrrrrrrrrrrr
            Padding(
              padding: EdgeInsets.all(TSizes.defaultspace),
              child: Column(
                children: [
                  TBANNERSLIDER(
                    banners: [
                      'assets/banners/1877.jpg',
                      'assets/banners/5501230.jpg',
                      'assets/banners/9888194.jpg',
                      'assets/banners/Black-Friday_web_banner_12.jpg',
                    ],
                  ),
                  SizedBox(height: 10),
                  //headingssssssssss--------
                  TsectionTEXTheading(
                    title: 'Popular Products',
                    onPressed: () => Get.to(() => ViewAllProducts()),
                  ),
                  SizedBox(height: 5),
                  //popular productssssssssssssssssssssss
                  TGRIDLayoutProducts(
                    itemcount: 4,
                    itemBuilder: (_, index) => TProductCardVertical(),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
