import 'package:finalproject/All_BRANDS/ALL_BRANDS.dart';
import 'package:finalproject/common/widgets/BRAND_CARD/brand_card.dart';
import 'package:finalproject/common/widgets/CARTCOUNTER/cart_counterICON.dart';
import 'package:finalproject/common/widgets/TAB_Bar/Tab_Bar.dart';
import 'package:finalproject/common/widgets/Tbrand_images/Brand_images.dart';
import 'package:finalproject/common/widgets/app_bar/Tapp_bar.dart';
import 'package:finalproject/common/widgets/seach_barSHAPES/search_shape.dart';
import 'package:finalproject/common/widgets/text_editors/heading_text.dart';
import 'package:finalproject/utilities/constants/colors.dart';
import 'package:finalproject/utilities/constants/size.dart';
import 'package:finalproject/utilities/helpers/helperr_functions.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

class StoreScreen extends StatelessWidget {
  const StoreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 5,
      child: Scaffold(
        //--------app bar-------------
        appBar: TAppBar(
          title: Text(
            'Store',
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          actions: [
            TCartCounterICON(
              iconcolor: Colors.white,
              onpressed: () {},
              icons: Iconsax.shopping_bag,
            ),
          ],
        ),
        body: NestedScrollView(
          headerSliverBuilder: (_, innerboxscrolled) {
            return [
              SliverAppBar(
                automaticallyImplyLeading: false,
                pinned: true,
                floating: true,
                backgroundColor:
                    THelperfunctions.isDrakMode(context)
                        ? TColors.black
                        : TColors.white,
                expandedHeight: 360,
                flexibleSpace: Padding(
                  padding: EdgeInsets.all(TSizes.defaultspace),
                  child: ListView(
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    children: [
                      //search barrrrrrrrrr-------
                      SizedBox(height: 7),
                      TSEARCHBAR(
                        icons: Iconsax.search_normal,
                        text: 'Search Products',
                        showbackground: false,
                        showborder: true,
                        padding: EdgeInsets.zero,
                      ),
                      SizedBox(height: 6),

                      //----------featureeeee brandssssss-----
                      TsectionTEXTheading(
                        title: 'Feature Brands',
                        onPressed: () => Get.to(() => AllBrands_Screen()),
                      ),
                      SizedBox(height: 8),

                      // below round container products------------
                      Padding(
                        padding: const EdgeInsets.only(left: 4, bottom: 5),
                        child: GridView.builder(
                          itemCount: 4,
                          shrinkWrap: true,
                          padding: EdgeInsets.zero,
                          physics: NeverScrollableScrollPhysics(),
                          gridDelegate:
                              SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 2,
                                mainAxisExtent: 75,
                              ),
                          itemBuilder: (_, index) {
                            return Padding(
                              padding: const EdgeInsets.all(2),
                              child: TBRAND_Card(showborder: true),
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                ),
                //---------------tabssssss-----------
                bottom: TTab_Bar(
                  tabs: [
                    Tab(child: Text('Sports')),
                    Tab(child: Text('Furniture')),
                    Tab(child: Text('Electronics')),
                    Tab(child: Text('Clothes')),
                    Tab(child: Text('Cosmetics')),
                  ],
                ),
              ),
            ];
          },
          // below the bottom tab barrrr-------------
          body: TabBarView(
            children: [
              TBrand_Images(),
              TBrand_Images(),
              TBrand_Images(),
              TBrand_Images(),
              TBrand_Images(),
            ],
          ),
        ),
      ),
    );
  }
}
