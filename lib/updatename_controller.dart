import 'package:finalproject/data/User_Repository/user_repository.dart';
import 'package:finalproject/data/repositiories/user_controller.dart';
import 'package:finalproject/features/shop/screens/profile/profile.dart';
import 'package:finalproject/utilities/Network_Manager/network_manager.dart';
import 'package:finalproject/utilities/pop_ups/full_screen_loaders.dart';
import 'package:finalproject/utilities/pop_ups/loaders.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

class UpdatenameController extends GetxController {
  static UpdatenameController get instance => Get.find();

  final firstname = TextEditingController();
  final lastname = TextEditingController();
  final userController = UserController.instance;
  final userrepository = Get.put(UserRepository());
  GlobalKey<FormState> updateUserNameFormkey = GlobalKey<FormState>();

  //init user data when home screen appears
  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
    initializesNames();
  }

  //fetch user record
  Future<void> initializesNames() async {
    firstname.text = userController.user.value.firstname;
    lastname.text = userController.user.value.lastname;
  }

  Future<void> updateUserName() async {
    try {
      //start loading
      Tfullscreen_Loader.openloadingDialog(
        'We are Updating Your Information',
        'assets/icons/loading.json',
      );

      //check internet connectivity
      final isconnected = await NetworkManager.instance.isConnected();
      if (!isconnected) {
        Tfullscreen_Loader.stoploading();
        return;
      }

      //form validation
      if (!updateUserNameFormkey.currentState!.validate()) {
        Tfullscreen_Loader.stoploading();
        return;
      }

      //update user first and last name in firbase firestore
      Map<String, dynamic> name = {
        'firstname': firstname.text.trim(),
        'lastName': lastname.text.trim(),
      };
      //get update single field by authentication page
      await userrepository.updateSingleField(name);

      //update the rx user value
      userController.user.value.firstname = firstname.text.trim();
      userController.user.value.lastname = lastname.text.trim();

      //remove loaderrrrrrrr
      Tfullscreen_Loader.stoploading();

      //show success screen
      TLoaders.successsnackbar(
        title: 'Congratulations',
        message: 'Your name has been updated',
      );
      //move to previous screen
      Get.offAll(() => Profile());
    } catch (e) {
      Tfullscreen_Loader.stoploading();
      TLoaders.errorSnackBar(title: 'Oh Snap', message: e.toString());
    }
  }
}
