import 'package:finalproject/CHECKOUT_PAGE/BILLING_sections/billing_AMOUNT_sections.dart';
import 'package:finalproject/CHECKOUT_PAGE/BILLING_sections/billing_PAYMENT_section.dart';
import 'package:finalproject/CHECKOUT_PAGE/BILLING_sections/billing_address_section.dart';
import 'package:finalproject/Cart_SCREEN/cart_list_items.dart';
import 'package:finalproject/bottom_navigation.dart';
import 'package:finalproject/common/widgets/app_bar/Tapp_bar.dart';
import 'package:finalproject/common/widgets/round_container/Round_container.dart';
import 'package:finalproject/features/shop/screens/SUCCESS_screens/success_screen.dart';
import 'package:finalproject/utilities/constants/size.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class TcheckoutPage extends StatelessWidget {
  const TcheckoutPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: TAppBar(
        showbackarrow: true,
        title: Text(
          'Order Review',
          style: Theme.of(context).textTheme.headlineSmall,
        ),
      ),
      //------------body-----------
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(TSizes.defaultspace),
          child: Column(
            children: [
              //items in cart--------
              CartListItems(),
              SizedBox(height: TSizes.spaceBottomSections),

              //----coupon textfield
              TRoundContainer(
                radius: 10,
                bordercolor: Colors.transparent,
                showborder: true,
                backgroundcolor: Colors.grey.shade400,
                padding: EdgeInsets.only(
                  top: TSizes.sm,
                  bottom: TSizes.sm,
                  right: TSizes.sm,
                  left: TSizes.md,
                ),
                child: Row(
                  children: [
                    Flexible(
                      child: TextFormField(
                        decoration: InputDecoration(
                          hintText: 'Have a promo code?? Enter here!',
                          border: InputBorder.none,
                          focusedBorder: InputBorder.none,
                          enabledBorder: InputBorder.none,
                          errorBorder: InputBorder.none,
                        ),
                      ),
                    ),
                    //--------button----------//
                    SizedBox(
                      child: ElevatedButton(
                        onPressed: () {},
                        child: Text('Apply'),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: TSizes.spaceBottomSections),

              //---------billing section--------
              TRoundContainer(
                padding: EdgeInsets.all(6),
                radius: 10,
                bordercolor: Colors.transparent,
                showborder: true,
                backgroundcolor: Colors.transparent.withOpacity(0.1),
                child: Column(
                  children: [
                    //pricing
                    BillingPaymentSection(),
                    SizedBox(height: TSizes.spaceBottomItems),
                    //divider
                    Divider(),
                    SizedBox(height: TSizes.spaceBottomItems),
                    //payment methods
                    BillingAmountSection(),
                    SizedBox(height: 4),
                    //address
                    BillingAddressSection(),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
      //-button-------------
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(20.0),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
          onPressed:
              () => Get.to(
                () => SuccessScreen(
                  image: 'assets/icons/Success animation.json',
                  onpressed: () => Get.offAll(() => BottomNavigation()),
                  subtitle: 'Your item will be shipped soon',
                  title: 'Payment Success',
                ),
              ),
          child: Text(
            'Checkout \$350.0',
            style: TextStyle(color: Colors.white),
          ),
        ),
      ),
    );
  }
}
