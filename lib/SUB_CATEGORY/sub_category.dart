import 'package:finalproject/common/widgets/PRODCUTS_CARDS/product_card_horizontal.dart';
import 'package:finalproject/common/widgets/Rounded_Image/Roundeed_image.dart';
import 'package:finalproject/common/widgets/app_bar/Tapp_bar.dart';
import 'package:finalproject/common/widgets/text_editors/heading_text.dart';
import 'package:finalproject/utilities/constants/size.dart';
import 'package:flutter/material.dart';

class SubCategory extends StatelessWidget {
  const SubCategory({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: TAppBar(title: Text('Sports'), showbackarrow: true),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(TSizes.defaultspace),
          child: Column(
            children: [
              //---------banner-------
              TROUNDEDImage(
                backgroundcolor: Colors.transparent,
                borderradius: 5,
                image: 'assets/banners/1877.jpg',
              ),
              SizedBox(height: TSizes.spaceBottomItems),

              //--------sub categoriessssssssss
              Column(
                children: [
                  //-----heading-----
                  TsectionTEXTheading(title: 'Sports Shirts', onPressed: () {}),
                  SizedBox(height: TSizes.spaceBottomItems),
                  SizedBox(
                    height: 100,
                    child: ListView.separated(
                      separatorBuilder:
                          (context, index) =>
                              SizedBox(width: TSizes.spaceBottomItems),
                      itemCount: 4,
                      scrollDirection: Axis.horizontal,
                      itemBuilder: (context, index) => ProductCardHorizontal(),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
