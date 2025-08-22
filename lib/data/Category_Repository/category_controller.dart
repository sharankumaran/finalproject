import 'package:finalproject/data/Category_Repository/category_repository.dart';
import 'package:finalproject/data/Category_model.dart';
import 'package:finalproject/utilities/pop_ups/loaders.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';

class CategoryController extends GetxController {
  static CategoryController get instance => Get.find();

  //vsriablessssssssssss
  final repository = Get.put(CategoryRepository());
  RxList<CategoryModel> allcategories = <CategoryModel>[].obs;
  RxList<CategoryModel> featuredCategories = <CategoryModel>[].obs;
  RxBool iscategoryisLoading = false.obs;
  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
    fetchCategories();
  }

  //ALL CATEGORIES AND FEATURED CATEGORIES FROM FIREBASE
  Future<void> fetchCategories() async {
    try {
      //start loading
      iscategoryisLoading.value = true;

      //frtch catrgoriessssss
      List<CategoryModel> categories = await repository.getAllcategories();
      allcategories.assignAll(categories);

      //get featred categoreissssssssssss
      featuredCategories.assignAll(
        categories.where(
          (Category) => Category.isFeatured && Category.parentId.isEmpty,
        ),
      );
    } catch (e) {
      TLoaders.errorSnackBar(title: 'OOPS FAILED!', message: e.toString());
    } finally {
      iscategoryisLoading.value = false;
    }
  }
}
