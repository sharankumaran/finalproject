import 'package:finalproject/VIEW_ALL_PRODUCTS/Sortable_products.dart';
import 'package:finalproject/common/widgets/app_bar/Tapp_bar.dart';
import 'package:finalproject/utilities/constants/size.dart';
import 'package:flutter/material.dart';

class ViewAllProducts extends StatelessWidget {
  const ViewAllProducts({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: TAppBar(title: Text('Popular Products'), showbackarrow: true),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(TSizes.defaultspace),
          child: T_SOTABLE_PRODUCTS(),
        ),
      ),
    );
  }
}
