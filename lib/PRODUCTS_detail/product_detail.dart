import 'package:finalproject/PRODUCTS_detail/products_meta_data.dart';
import 'package:finalproject/common/widgets/BOttom_ADDtocart/bottom_addtocart.dart';
import 'package:finalproject/common/widgets/PRODUCTS_attributes/product_attribute.dart';
import 'package:finalproject/common/widgets/REVIEW_screen/review_Screen.dart';
import 'package:finalproject/common/widgets/products_slide_Image_/product_slide_image.dart';
import 'package:finalproject/common/widgets/text_editors/heading_text.dart';
import 'package:finalproject/utilities/constants/size.dart';
import 'package:flutter/material.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/utils.dart';
import 'package:iconsax/iconsax.dart';
import 'package:readmore/readmore.dart';

class ProductDetail extends StatelessWidget {
  const ProductDetail({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      //---bottom add to cart --------
      bottomNavigationBar: BottomAddtocart(),
      body: SingleChildScrollView(
        child: Column(
          children: [
            //-------product image sliderrrrrrrrrr-------
            T_PRODUCT_IMAGE_SLIDER(),

            //-----product details-------
            Padding(
              padding: EdgeInsets.only(
                right: TSizes.defaultspace,
                left: TSizes.defaultspace,
                bottom: TSizes.defaultspace,
              ),
              child: Column(
                children: [
                  //rating &&&&&&& share icon--------
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      //ratingsssssssss
                      Row(
                        children: [
                          Icon(Iconsax.star5, color: Colors.amber, size: 25),
                          SizedBox(width: TSizes.spaceBottomItems / 2),
                          Text.rich(
                            TextSpan(
                              children: [
                                TextSpan(
                                  text: '5.0',
                                  style: Theme.of(context).textTheme.bodyMedium,
                                ),
                                TextSpan(text: '(200)'),
                              ],
                            ),
                          ),
                        ],
                      ),
                      IconButton(
                        onPressed: () {},
                        icon: Icon(Icons.share, size: TSizes.iconMd),
                      ),
                    ],
                  ),

                  //price-----,title,,stock and brand-----
                  ProductsMetaData(),
                  //attributes---------
                  ProductAttribute(),
                  SizedBox(height: 8),
                  //checkout-----------button-------------
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue,
                        iconColor: Colors.blueAccent,
                      ),
                      child: Text(
                        'Check-Out',
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                  ),
                  SizedBox(height: 8),
                  //description-------------
                  TsectionTEXTheading(
                    title: 'Description',
                    showactionbutton: false,
                  ),
                  SizedBox(height: TSizes.spaceBottomItems),
                  ReadMoreText(
                    'This is a product for red nike shoes ,and there are more things that can be added but i am closed to the packing and handling the products, You can order by this store or go to the shop',
                    trimLines: 2,
                    trimMode:
                        TrimMode
                            .Line, //its showing a dottedd ltter and readmore
                    trimCollapsedText: 'Read More',
                    trimExpandedText: 'Less',
                    moreStyle: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                    ),
                    lessStyle: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  //--------reviewsssss--------------
                  Divider(),
                  SizedBox(height: TSizes.spaceBottomItems),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      TsectionTEXTheading(
                        title: 'Reviews(200)',
                        showactionbutton: false,
                      ),
                      IconButton(
                        onPressed: () => Get.to(TReviewScreen()),
                        icon: Icon(Iconsax.arrow_right_3),
                      ),
                    ],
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
