import 'package:carousel_slider/carousel_slider.dart';
import 'package:finalproject/common/widgets/Image_Banner/image_banner.dart';
import 'package:finalproject/common/widgets/custom_shapes/circular_container.dart';
import 'package:finalproject/features/shop/controller/home_controller.dart';
import 'package:finalproject/utilities/constants/colors.dart';
import 'package:flutter/material.dart';
import 'package:get/instance_manager.dart';
import 'package:get/state_manager.dart';

class TBANNERSLIDER extends StatelessWidget {
  const TBANNERSLIDER({super.key, required this.banners});
  final List<String> banners;
  @override
  Widget build(BuildContext context) {
    final controller = Get.put(HomeController());
    return Column(
      children: [
        CarouselSlider(
          items: banners.map((url) => TimageSLIDER(image: url)).toList(),

          options: CarouselOptions(
            onPageChanged: (index, _) => controller.updatepageIndicator(index),
            viewportFraction: 1,
          ),
        ),
        SizedBox(height: 5),
        Center(
          child: Obx(
            () => Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                for (int i = 0; i < banners.length; i++)
                  TCircularContainer(
                    width: 20,
                    height: 5,
                    margin: const EdgeInsets.only(right: 10),
                    backgroundcolor:
                        controller.carousalCurrentIndex.value == i
                            ? TColors.primary
                            : TColors.darkgrey,
                  ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
