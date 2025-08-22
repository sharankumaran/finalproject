import 'dart:io';

import 'package:dio/dio.dart' as dio;
import 'package:finalproject/data/User_Repository/user_repository.dart';
import 'package:finalproject/data/repositiories/Authentication_Repository.dart';
import 'package:finalproject/data/repositiories/reauthenticate_login_form.dart';
import 'package:finalproject/features/authentication/screens/login%20page/login.dart';
import 'package:finalproject/utilities/Network_Manager/network_manager.dart';
import 'package:finalproject/utilities/USER_MODEL/user_model.dart';
import 'package:finalproject/utilities/constants/size.dart';
import 'package:finalproject/utilities/pop_ups/full_screen_loaders.dart';
import 'package:finalproject/utilities/pop_ups/loaders.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

class UserController extends GetxController {
  static UserController get instance => Get.find();

  final hidepassword = false.obs;
  final verifyEmail = TextEditingController();
  final verifypassword = TextEditingController();
  GlobalKey<FormState> reauthformkey = GlobalKey<FormState>();
  Rx<UserModel> user = UserModel.empty().obs;
  final userRepository = Get.put(UserRepository());
  RxBool isprofileuploading = false.obs;
  RxBool profileloading = false.obs;
  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
    fetchUserRecord();
  }

  final profileLOADING = false.obs;
  //------------fetch user record
  Future<void> fetchUserRecord() async {
    try {
      profileLOADING.value = true;
      final user = await userRepository.fetchuserDetails();
      this.user(user);
    } catch (e) {
      user(UserModel.empty());
    } finally {
      profileLOADING.value = false;
    }
  }

  //save user record from any registriation provider
  Future<void> saveuserRecord(UserCredential? usercredential) async {
    try {
      if (usercredential != null) {
        //convert name to first and last name-------
        final nameparts = UserModel.nameParts(
          usercredential.user!.displayName ?? '',
        );
        final username = UserModel.generateUsername(
          usercredential.user!.displayName ?? '',
        );

        //map data
        final user = UserModel(
          id: usercredential.user!.uid,
          email: usercredential.user!.email ?? '',
          firstname: nameparts[0],
          lastname: nameparts.length > 1 ? nameparts.sublist(1).join('') : '',
          phonenumber: usercredential.user!.phoneNumber ?? '',
          profilepicture: usercredential.user!.photoURL ?? '',
          username: username,
        );
        //save user data=-------------------
        await userRepository.saveuserRecord(user);
      }
    } catch (e) {
      TLoaders.warningSnackbar(
        title: 'Data Not Saved',
        message:
            'Something Went Wrong while saving your Information.You can Re-Save your Data In Your Profile',
      );
    }
  }

  //delete account waring
  void deleteAccountWarningPopUp() {
    Get.defaultDialog(
      contentPadding: EdgeInsets.all(TSizes.md),
      title: 'Delete Account',
      middleText:
          'Are you Sure You Want To Delete Account Permanently?This Action is Not Reversible and All of your Data will be Remoed',
      confirm: ElevatedButton(
        onPressed: () async => deleteuserAccount(),
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.red,
          side: BorderSide(color: Colors.red),
        ),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: TSizes.lg),
          child: Text('Delete'),
        ),
      ),
      cancel: OutlinedButton(
        onPressed: () => Navigator.of(Get.overlayContext!).pop(),
        child: Text('Cancel'),
      ),
    );
  }

  //delete user account
  void deleteuserAccount() async {
    try {
      Tfullscreen_Loader.openloadingDialog(
        'Processing',
        'assets/icons/loading.json',
      );
      //first re-authentication user
      final auth = AuthenticationRepository.instance;
      final provider =
          auth.authuser!.providerData.map((e) => e.providerId).first;
      if (provider.isNotEmpty) {
        //reverify auth email
        if (provider == 'google.com') {
          await auth.signinwithgoogle();
          await auth.deleteAccount();
          Tfullscreen_Loader.stoploading();
          Get.offAll(() => Login());
        } else if (provider == 'password') {
          Tfullscreen_Loader.stoploading();
          Get.to(() => ReauthenticateLoginForm());
        }
      }
    } catch (e) {
      Tfullscreen_Loader.stoploading();
      TLoaders.warningSnackbar(title: 'Oh Snap!', message: e.toString());
    }
  }

  //reauthenticate before deletinggggggg
  Future<void> reauthenticateEmailAndPasswordUser() async {
    try {
      Tfullscreen_Loader.openloadingDialog(
        'Processing',
        'assets/icons/loading.json',
      );
      //check internet
      final isconnected = await NetworkManager.instance.isConnected();
      if (!isconnected) {
        Tfullscreen_Loader.stoploading();
        return;
      }
      if (!reauthformkey.currentState!.validate()) {
        Tfullscreen_Loader.stoploading();
        return;
      }

      await AuthenticationRepository.instance
          .reAuthenticationWithEmailandPassword(
            verifyEmail.text.trim(),
            verifypassword.text.trim(),
          );
      await AuthenticationRepository.instance.deleteAccount();
      Tfullscreen_Loader.stoploading();
      Get.offAll(() => Login());
    } catch (e) {
      Tfullscreen_Loader.stoploading();
      TLoaders.warningSnackbar(title: 'Oh Snap!', message: e.toString());
    }
  }

  //update----profile picture---------
  Future<void> updateProfilePicture() async {
    try {
      //start loading
      isprofileuploading.value = true;

      //pick image from gallery
      XFile? image = await ImagePicker().pickImage(
        source: ImageSource.gallery,
        maxHeight: 512,
        maxWidth: 512,
      );
      if (image == null) return;

      //convert XFILE TO FILE
      File file = File(image.path);

      //---DELETE USER CURRENT PROFILE PICTURE
      if (user.value.publicId.isNotEmpty) {
        await userRepository.deleteProfilePicture(user.value.publicId);
      }

      //upload profile pic to cloudinary
      dio.Response response = await userRepository.uploadImage(file);
      if (response.statusCode == 200) {
        //get data-----------------
        final data = response.data;
        final imageurl = data['url'];
        final publicId = data['public_id'];

        //--------update preofile picture from firestore
        await userRepository.updateSingleField({
          'Profilepicture': imageurl,
          'publicId': publicId,
        });

        //update profile and id from RX USER
        user.value.profilepicture = imageurl;
        user.value.publicId = publicId;

        user.refresh();

        //success messageeeeeeee
        TLoaders.successsnackbar(
          title: 'Congratulations!',
          message: 'Profile image Updated Successfully',
        );
      } else {
        throw 'Failed to upload the Profile Picture';
      }
    } catch (e) {
      TLoaders.errorSnackBar(title: 'Oh Snap!', message: e.toString());
    } finally {
      isprofileuploading.value = false;
    }
  }
}
