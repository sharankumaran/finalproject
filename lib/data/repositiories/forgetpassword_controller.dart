import 'package:finalproject/data/repositiories/Authentication_Repository.dart';
import 'package:finalproject/features/authentication/screens/password_configuration/reset_password.dart';
import 'package:finalproject/utilities/Network_Manager/network_manager.dart';
import 'package:finalproject/utilities/pop_ups/full_screen_loaders.dart';
import 'package:finalproject/utilities/pop_ups/loaders.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

class ForgetpasswordController extends GetxController {
  static ForgetpasswordController get instance => Get.find();

  //variables
  final email = TextEditingController();
  GlobalKey<FormState> forgetpasswordFormkey = GlobalKey<FormState>();

  //send reset password mailllllllll
  sendpasswordResetMail() async {
    try {
      //start loading
      Tfullscreen_Loader.openloadingDialog(
        'Processing Your Request',
        'assets/icons/loading.json',
      );

      //check internet connectivity
      final isconnected = await NetworkManager.instance.isConnected();
      if (!isconnected) {
        Tfullscreen_Loader.stoploading();
        return;
      }
      //form vqlidqtionnnnnnnnnn
      if (!forgetpasswordFormkey.currentState!.validate()) {
        Tfullscreen_Loader.stoploading();
        return;
      }
      //send email and reset password
      await AuthenticationRepository.instance.sendPasswordResetEmail(
        email.text.trim(),
      );

      //remove loader
      Tfullscreen_Loader.stoploading();

      //success screen
      TLoaders.successsnackbar(
        title: 'Email Sent',
        message: 'Email link send to reset your password'.tr,
      );

      //redirect
      Get.to(() => ResetPassword(email: email.text.trim()));
    } catch (e) {
      Tfullscreen_Loader.stoploading();
      TLoaders.errorSnackBar(title: 'Oh Snap', message: e.toString());
    }
  }

  resendPasswordResetemail(String email) async {
    try {
      //start loading
      Tfullscreen_Loader.openloadingDialog(
        'Processing Your Request',
        'assets/icons/loading.json',
      );

      //check internet connectivity
      final isconnected = await NetworkManager.instance.isConnected();
      if (!isconnected) {
        Tfullscreen_Loader.stoploading();
        return;
      }

      //send mail to reset password
      await AuthenticationRepository.instance.sendPasswordResetEmail(email);

      //remove loader
      Tfullscreen_Loader.stoploading();

      //show success screen
      TLoaders.successsnackbar(
        title: 'Email-Sent',
        message: 'Email link Sent to reset your Password! Now',
      );
    } catch (e) {
      Tfullscreen_Loader.stoploading();
      TLoaders.errorSnackBar(title: 'Oh Snap', message: e.toString());
    }
  }
}
