import 'package:finalproject/All_BRANDS/brand_product.dart';
import 'package:finalproject/common/widgets/BRAND_CARD/brand_card.dart';
import 'package:finalproject/common/widgets/GRID_PRODUCTS/Grid_layout.dart';
import 'package:finalproject/common/widgets/app_bar/Tapp_bar.dart';
import 'package:finalproject/common/widgets/text_editors/heading_text.dart';
import 'package:finalproject/utilities/constants/size.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AllBrands_Screen extends StatelessWidget {
  const AllBrands_Screen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: TAppBar(title: Text('Brands'), showbackarrow: true),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(TSizes.defaultspace),
          child: Column(
            children: [
              //--------heading------
              TsectionTEXTheading(title: 'Brands', showactionbutton: false),
              SizedBox(height: TSizes.spaceBottomItems),

              //---------brandsssss
              TGRIDLayoutProducts(
                itemcount: 8,
                mainaxisExtent: 70,

                itemBuilder:
                    (_, index) => TBRAND_Card(
                      showborder: true,
                      onTap: () => Get.to(() => Brand_Product()),
                    ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
