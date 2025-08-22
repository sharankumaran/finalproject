import 'package:finalproject/VIEW_ALL_PRODUCTS/Sortable_products.dart';
import 'package:finalproject/common/widgets/BRAND_CARD/brand_card.dart';
import 'package:finalproject/common/widgets/app_bar/Tapp_bar.dart';
import 'package:finalproject/utilities/constants/size.dart';
import 'package:flutter/material.dart';

class Brand_Product extends StatelessWidget {
  const Brand_Product({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: TAppBar(title: Text('Nike'), showbackarrow: true),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(TSizes.defaultspace),
          child: Column(
            children: [
              //brand----------detail-------
              TBRAND_Card(showborder: true),
              SizedBox(height: TSizes.spaceBottomItems),
              T_SOTABLE_PRODUCTS(),
            ],
          ),
        ),
      ),
    );
  }
}
