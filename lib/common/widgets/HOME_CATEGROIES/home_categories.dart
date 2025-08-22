import 'package:finalproject/SUB_CATEGORY/sub_category.dart';
import 'package:finalproject/common/widgets/home_vertical_images/vertical_imagehome.dart';
import 'package:finalproject/data/Category_Repository/category_controller.dart';
import 'package:finalproject/data/Category_model.dart';
import 'package:finalproject/shimmer.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class THOMECATEGORIES extends StatelessWidget {
  const THOMECATEGORIES({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(CategoryController());
    return Obx(() {
      final categories = controller.featuredCategories;

      if (controller.iscategoryisLoading.value) {
        return TshimmerEffect(width: 100, height: 100);
      }

      //is emprtyyyyyyyyyyyyyy
      if (categories.isEmpty) {
        return Text('Categories Not Found');
      }
      return SizedBox(
        height: 100,
        child: ListView.builder(
          shrinkWrap: true,
          itemCount: categories.length,
          scrollDirection: Axis.horizontal,
          itemBuilder: (_, index) {
            CategoryModel category = categories[index];
            return TVerticalIMAGEtext(
              image: category.image,
              title: category.name,
              onTap: () => Get.to(SubCategory()),
              backgroundcolor: Colors.grey[300],
            );
          },
        ),
      );
    });
  }
}
