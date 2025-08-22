import 'package:finalproject/ADDRESSES_SCREEN/TUSER_address_screen.dart';
import 'package:finalproject/ORDER_SCREEN/order_screen.dart';
import 'package:finalproject/common/widgets/Primaryheader_container.dart/primary_header.dart';
import 'package:finalproject/common/widgets/Rounded_Image/Roundeed_image.dart';
import 'package:finalproject/common/widgets/SETTIngs_Listtile/Settings_listTile.dart';
import 'package:finalproject/common/widgets/app_bar/Tapp_bar.dart';
import 'package:finalproject/common/widgets/text_editors/heading_text.dart';
import 'package:finalproject/data/repositiories/user_controller.dart';
import 'package:finalproject/features/authentication/screens/login%20page/login.dart';
import 'package:finalproject/features/shop/screens/profile/profile.dart';
import 'package:finalproject/utilities/constants/size.dart';
import 'package:flutter/material.dart';
import 'package:get/route_manager.dart';
import 'package:iconsax/iconsax.dart';

class Settings extends StatelessWidget {
  const Settings({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = UserController.instance;
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            //headerrrrrrrrrrrrrrrr
            TPrimaryHeaderContainer(
              child: Column(
                children: [
                  TAppBar(
                    title: Text(
                      'My Account',
                      style: Theme.of(
                        context,
                      ).textTheme.headlineMedium!.apply(color: Colors.white),
                    ),
                  ),

                  //useer profile cardddddddddd-------
                  ListTile(
                    leading: TROUNDEDImage(
                      backgroundcolor: Colors.transparent,
                      borderradius: 40,
                      image: 'assets/products/9440461.jpg',
                      width: 70,
                      height: 70,
                    ),

                    title: Text(
                      controller.user.value.fullname,
                      style: Theme.of(
                        context,
                      ).textTheme.headlineMedium!.apply(color: Colors.white),
                    ),
                    subtitle: Text(
                      controller.user.value.email,
                      style: Theme.of(
                        context,
                      ).textTheme.bodySmall!.apply(color: Colors.white),
                    ),
                    trailing: IconButton(
                      onPressed: () => Get.to(Profile()),
                      icon: Icon(Iconsax.edit, color: Colors.white),
                    ),
                  ),
                  SizedBox(height: TSizes.spaceBottomSections),
                ],
              ),
            ),
            //bodyyyyyyyyyyyyyyyyyyyyyyyy
            Padding(
              padding: EdgeInsets.all(14),
              child: Column(
                children: [
                  //------ACCOUNT SETTINGSSSS----headingsssssss--
                  TsectionTEXTheading(
                    title: 'Account Settings',
                    showactionbutton: false,
                  ),
                  SizedBox(height: TSizes.spaceBottomItems),
                  //--------all detailsssssss----------
                  SettingsListtile(
                    //-----ADDRESS-------------
                    icon: Iconsax.safe_home,
                    subtitle: 'Set Shopping Delivery Address',
                    title: 'My Address',
                    ontap: () => Get.to(TuserAddressScreen()),
                  ),
                  SettingsListtile(
                    icon: Iconsax.shopping_cart,
                    subtitle: 'Add Remove-Products and move to checkout',
                    title: 'My Cart',
                  ),
                  SettingsListtile(
                    icon: Iconsax.bag_tick,
                    subtitle: 'In progress adn Completed the Orders',
                    title: 'My Orders',
                    ontap: () => Get.to(OrderScreen()),
                  ),
                  SettingsListtile(
                    icon: Iconsax.bank,
                    subtitle: 'Withdraw balance to registered Bank-Account',
                    title: 'Bank Account',
                  ),
                  SettingsListtile(
                    icon: Iconsax.discount_shape,
                    subtitle: 'List of all the discounted coupons',
                    title: 'My Coupons',
                  ),
                  SettingsListtile(
                    icon: Iconsax.notification,
                    subtitle: 'Set any kind of notification messages',
                    title: 'Notifications',
                  ),
                  SettingsListtile(
                    icon: Iconsax.security_card,
                    subtitle: 'Manage data usage and connected accounts',
                    title: 'Account Privacy',
                  ),

                  //------APPP SETTINGSSSSSSSSSSS---------
                  SizedBox(height: TSizes.spaceBottomSections),
                  TsectionTEXTheading(
                    title: 'App Settings',
                    showactionbutton: false,
                  ),
                  SizedBox(height: TSizes.spaceBottomItems),
                  SettingsListtile(
                    icon: Iconsax.document_upload,
                    subtitle: 'Upload data to your Cloud Firebase',
                    title: 'Load Data',
                  ),
                  SettingsListtile(
                    icon: Iconsax.location,
                    subtitle: 'Set Reccomendations based on Location',
                    title: 'GeoLocation',
                    trailing: Switch(value: false, onChanged: (value) {}),
                  ),
                  SettingsListtile(
                    icon: Iconsax.security_user,
                    subtitle: 'Search Result is Safe For All ages',
                    title: 'Safe-Mode',
                    trailing: Switch(value: false, onChanged: (value) {}),
                  ),
                  SettingsListtile(
                    icon: Iconsax.image,
                    subtitle: 'Set image quality to be seen',
                    title: 'HD Image Quality',
                    trailing: Switch(value: false, onChanged: (value) {}),
                  ),

                  //---------------logout button--------------
                  SizedBox(height: TSizes.spaceBottomSections),
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton(
                      onPressed: () => Get.to(() => Login()),
                      child: Text('LogOut'),
                    ),
                  ),
                  SizedBox(height: 10),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
