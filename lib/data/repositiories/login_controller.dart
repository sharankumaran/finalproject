import 'package:finalproject/data/repositiories/Authentication_Repository.dart';
import 'package:finalproject/data/repositiories/user_controller.dart';
import 'package:finalproject/utilities/Network_Manager/network_manager.dart';
import 'package:finalproject/utilities/pop_ups/full_screen_loaders.dart';
import 'package:finalproject/utilities/pop_ups/loaders.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class LoginController extends GetxController {
  // variables

  final rememberMe = false.obs;
  final hidepassword = true.obs;
  final localstorage = GetStorage();
  final email = TextEditingController();
  final password = TextEditingController();
  GlobalKey<FormState> loginformkey = GlobalKey<FormState>();
  //---------------user controller---------
  final usercontroller = Get.put(UserController());

  @override
  void onInit() {
    email.text = localstorage.read('REMEMBER_ME_EMAIL') ?? '';
    password.text = localstorage.read('REMEMBER_ME_PASSWORD') ?? '';
    super.onInit();
  }

  //emaail and password signin----------
  Future<void> emailandPasswordSignIn() async {
    try {
      //startloading
      Tfullscreen_Loader.openloadingDialog(
        'Logging In You',
        'assets/icons/loading.json',
      );
      //check internet connectivity
      final isConnected = await NetworkManager.instance.isConnected();
      if (!isConnected) {
        Tfullscreen_Loader.stoploading();
        return;
      }
      //form validation
      if (!loginformkey.currentState!.validate()) {
        Tfullscreen_Loader.stoploading();
        return;
      }

      //save data if remember me is selected
      if (rememberMe.value) {
        localstorage.write('REMEMBER_ME_EMAIL', email.text.trim());
        localstorage.write('REMEMBER_ME_PASSWORD', password.text.trim());
      }

      //login user using email and password authentication
      final userCredentials = await AuthenticationRepository.instance
          .loginwithEmailandPassword(email.text.trim(), password.text.trim());

      //remove loader
      Tfullscreen_Loader.stoploading();

      //redirect
      AuthenticationRepository.instance.screenRedirect();
    } catch (e) {
      Tfullscreen_Loader.stoploading();
      TLoaders.errorSnackBar(title: 'Oh Snap', message: e.toString());
    }
  }

  //--------google signin authentication--------
  Future<void> googlesignin() async {
    try {
      //start loadinggg
      Tfullscreen_Loader.openloadingDialog(
        'Logging You In',
        'assets/icons/loading.json',
      );

      //check internet connectivity
      final isconnected = await NetworkManager.instance.isConnected();
      if (!isconnected) {
        Tfullscreen_Loader.stoploading();
        return;
      }
      //google authentication---------
      final usercrentials =
          await AuthenticationRepository.instance.signinwithgoogle();

      //save user record-----------
      await usercontroller.saveuserRecord(usercrentials);

      //=-------------remove loaderrrrrrrrrrr
      Tfullscreen_Loader.stoploading();

      //-----------redirect
      AuthenticationRepository.instance.screenRedirect();
    } catch (e) {
      Tfullscreen_Loader.stoploading();
      TLoaders.errorSnackBar(title: 'Oh Snap', message: e.toString());
    }
  }
}
