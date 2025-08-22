import 'package:finalproject/common/widgets/CARTCOUNTER/cart_counterICON.dart';
import 'package:finalproject/common/widgets/app_bar/Tapp_bar.dart';
import 'package:finalproject/data/repositiories/user_controller.dart';
import 'package:finalproject/shimmer.dart';
import 'package:finalproject/utilities/constants/colors.dart';
import 'package:finalproject/utilities/constants/text_strings.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

class THOMEAPPbar extends StatelessWidget {
  const THOMEAPPbar({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(UserController());
    return TAppBar(
      title: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            TTexts.homeappBartitle,
            style: Theme.of(
              context,
            ).textTheme.labelSmall!.apply(color: TColors.grey),
          ),
          Obx(() {
            if (controller.profileLOADING.value) {
              //display a shimmer loader while user profile is being loaded
              return TshimmerEffect(width: 80, height: 15);
            } else {
              return Text(
                controller.user.value.fullname,
                style: Theme.of(
                  context,
                ).textTheme.headlineSmall!.apply(color: TColors.white),
              );
            }
          }),
        ],
      ),
      actions: [
        TCartCounterICON(
          onpressed: () {},
          iconcolor: Colors.white,
          icons: Iconsax.shopping_bag,
        ),
      ],
    );
  }
}
