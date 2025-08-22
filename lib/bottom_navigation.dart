import 'package:finalproject/features/personalization/screens/settings.dart';
import 'package:finalproject/features/shop/screens/favourites_screen/favourite_screen.dart';
import 'package:finalproject/features/shop/screens/home_screen/home_screen.dart';
import 'package:finalproject/features/shop/screens/store_screen/store_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

class BottomNavigation extends StatelessWidget {
  const BottomNavigation({super.key});

  @override
  Widget build(BuildContext context) {
    //instance of navigation controller ///////
    final controller = Get.put(Navigationcontroller());
    return Scaffold(
      bottomNavigationBar: Obx(
        // redraw the screen for using obxxxxxxxxxx
        () => NavigationBar(
          height: 60,
          elevation: 0,
          selectedIndex: controller.selectedindex.value,
          onDestinationSelected:
              (index) => controller.selectedindex.value = index,
          destinations: [
            NavigationDestination(icon: Icon(Iconsax.home), label: 'Home'),
            NavigationDestination(icon: Icon(Iconsax.shop), label: 'Shop'),
            NavigationDestination(
              icon: Icon(Iconsax.heart),
              label: 'Favourites',
            ),
            NavigationDestination(icon: Icon(Iconsax.user), label: 'Profile'),
          ],
        ),
      ),
      body: Obx(() => controller.screens[controller.selectedindex.value]),
    );
  }
}

class Navigationcontroller extends GetxController {
  final Rx<int> selectedindex = 0.obs; // observed by the widget

  final screens = [HomeScreen(), StoreScreen(), FavouriteScreen(), Settings()];
}
