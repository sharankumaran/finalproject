import 'package:finalproject/CHECKOUT_PAGE/Tcheckout_page.dart';
import 'package:finalproject/Cart_SCREEN/cart_list_items.dart';
import 'package:finalproject/common/widgets/app_bar/Tapp_bar.dart';
import 'package:finalproject/utilities/constants/size.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class TCart_Screen extends StatelessWidget {
  const TCart_Screen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: TAppBar(
        showbackarrow: true,
        title: Text('Cart', style: Theme.of(context).textTheme.headlineSmall),
      ),
      body: Padding(
        padding: EdgeInsets.all(TSizes.defaultspace),
        child: CartListItems(),
      ),
      //---------checkout button-------//
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(20.0),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
          onPressed: () => Get.to(() => TcheckoutPage()),
          child: Text(
            'Checkout \$350.0',
            style: TextStyle(color: Colors.white),
          ),
        ),
      ),
    );
  }
}
