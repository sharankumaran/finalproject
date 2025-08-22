import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:finalproject/data/Cloudinary_SERVIES/cloduinary_servies.dart';
import 'package:finalproject/data/repositiories/Authentication_Repository.dart';
import 'package:finalproject/keys.dart';
import 'package:finalproject/utilities/EXCEPTIONS/firebaseauthexception.dart';
import 'package:finalproject/utilities/USER_MODEL/user_model.dart';
import 'package:get/get.dart';
import 'package:dio/dio.dart' as dio;

class UserRepository extends GetxController {
  static UserRepository get instance => Get.find();
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  //cloudinary services
  final cloduinaryServies = Get.put(CloduinaryServies());

  //function to save user data to firestore
  Future<void> saveuserRecord(UserModel user) async {
    try {
      await _db.collection("users").doc(user.id).set(user.tojson());
    } catch (e) {
      throw 'something went wrong .please try again';
    }
  }

  //function to fetch user details based on user id
  Future<UserModel> fetchuserDetails() async {
    try {
      final documentSnapshot =
          await _db
              .collection("users")
              .doc(AuthenticationRepository.instance.authuser?.uid)
              .get();
      if (documentSnapshot.exists) {
        return UserModel.fromsnapshot(documentSnapshot);
      } else {
        return UserModel.empty();
      }
    } on FirebaseException catch (e) {
      throw Tfirebaseauthexception(e.code).message;
    } catch (e) {
      throw 'Something Went Wrong .Please Try Again';
    }
  }

  //function to update user data in firestore
  Future<void> updateUserDetails(UserModel updateUser) async {
    try {
      await _db
          .collection("users")
          .doc(updateUser.id)
          .update(updateUser.tojson());
    } on FirebaseException catch (e) {
      throw Tfirebaseauthexception(e.code).message;
    } catch (e) {
      throw 'Something Went Wrong.Please Try again';
    }
  }

  //update any field in specific user collection
  Future<void> updateSingleField(Map<String, dynamic> json) async {
    try {
      await _db
          .collection("users")
          .doc(AuthenticationRepository.instance.authuser?.uid)
          .update(json);
    } on FirebaseException catch (e) {
      throw Tfirebaseauthexception(e.code).message;
    } catch (e) {
      throw 'Something Went Wrong.Please Try again ';
    }
  }

  //function to remove user data from firestore
  Future<void> removeUserRecord(String userId) async {
    try {
      await _db.collection("users").doc(userId).delete();
    } on FirebaseException catch (e) {
      throw Tfirebaseauthexception(e.code).message;
    } catch (e) {
      throw 'something Went wrong .Please try again';
    }
  }

  //UPLOAD PROFILE PICTURE BY USING  CLOUDINARY

  Future<dio.Response> uploadImage(File image) async {
    try {
      //-----------we create a file for apis please see that
      dio.Response response = await cloduinaryServies.uploadImage(
        image,
        Keys.profileFolder,
      );
      return response;
    } catch (e) {
      throw 'Failed to upload profile picture.Please try Again';
    }
  }

  //--------DELETE UPDATE PROFILE PICTURE
  Future<dio.Response> deleteProfilePicture(String publicId) async {
    try {
      
      dio.Response response = await cloduinaryServies.deleteImage(publicId);

      return response;
    } catch (e) {
      throw 'Something went Wrong please try again';
    }
  }
}
