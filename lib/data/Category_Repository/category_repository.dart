import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:finalproject/data/Category_model.dart';
import 'package:finalproject/data/Cloudinary_SERVIES/cloduinary_servies.dart';
import 'package:finalproject/keys.dart';
import 'package:finalproject/utilities/EXCEPTIONS/firebaseauthexception.dart';
import 'package:finalproject/utilities/helpers/helperr_functions.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:dio/dio.dart' as dio;

class CategoryRepository extends GetxController {
  static CategoryRepository get instance => Get.find();

  //variables
  final _db = FirebaseFirestore.instance;
  final cloudinaryservices = Get.put(CloduinaryServies());

  //upload list of categoriesssssssssssssss
  Future<void> uploadCategories(List<CategoryModel> categories) async {
    try {
      for (final Category in categories) {
        // WE IMPLEMENT ASSESTOFILE IN helperfunction folder AND WE CALL THE category inside here
        File image = await THelperfunctions.assetToFile(Category.image);
        dio.Response response = await cloudinaryservices.uploadImage(
          image,
          Keys.categoryfolder,
        );
        if (response.statusCode == 200) {
          Category.image = response.data['url'];
        }
        await _db
            .collection(Keys.categoryCollection)
            .doc(Category.id)
            .set(Category.tojson());
        print('category uploaded:${Category.name}');
      }
    } catch (e) {}
  }

  //TO FETCH ALL THE LIST OF CATEGORIES
  Future<List<CategoryModel>> getAllcategories() async {
    try {
      final query = await _db.collection(Keys.categoryCollection).get();
      if (query.docs.isNotEmpty) {
        List<CategoryModel> categories =
            query.docs
                .map((document) => CategoryModel.fromSnapshot(document))
                .toList();
        return categories;
      }
      return [];
    } on FirebaseException catch (e) {
      throw Tfirebaseauthexception(e.code).message;
    } catch (e) {
      throw 'Something went wrong .Please try again';
    }
  }
}
