import 'package:finalproject/data/User_Repository/user_repository.dart';
import 'package:finalproject/data/repositiories/Authentication_Repository.dart';
import 'package:finalproject/data/repositiories/user_controller.dart';
import 'package:finalproject/features/authentication/screens/verify_email/verify_email.dart';
import 'package:finalproject/utilities/Network_Manager/network_manager.dart';
import 'package:finalproject/utilities/USER_MODEL/user_model.dart';
import 'package:finalproject/utilities/pop_ups/full_screen_loaders.dart';
import 'package:finalproject/utilities/pop_ups/loaders.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

class SignupController extends GetxController {
  static SignupController get instance => Get.find();

  //----------variables
  final hidepassword = true.obs; //observable for hiding/showing password
  final privacypolicy = true.obs; //observer for privacy policy
  final email = TextEditingController();
  final lastname = TextEditingController();
  final username = TextEditingController();
  final password = TextEditingController();
  final firstname = TextEditingController();
  final phonenumber = TextEditingController();
  final userController = Get.put(UserController());
  //------form
  GlobalKey<FormState> signupformKey = GlobalKey<FormState>();
  //------signup---------
  void signup() async {
    try {
      //start loading
      Tfullscreen_Loader.openloadingDialog(
        'We are Processing Your Information',
        'assets/icons/loading.json',
      );
      //check internet connectivity
      final isConnected = await NetworkManager.instance.isConnected();
      if (!isConnected) {
        Tfullscreen_Loader.stoploading();
        return;
      }

      //form validationnnn
      if (!signupformKey.currentState!.validate()) {
        Tfullscreen_Loader.stoploading();
        return;
      }

      //privacy policy check
      if (!privacypolicy.value) {
        TLoaders.warningSnackbar(
          title: 'Accept Privacy Policy',
          message:
              'In order to create an account ,you must have to read and accept the privacy policy & terms of use',
        );
        Tfullscreen_Loader.stoploading();
        return;
      }
      //register user in the firebase authentication and save user data in firebase
      // ignore: non_constant_identifier_names
      final userCredential = await AuthenticationRepository.instance
          .registerwithEmailandPassword(
            email.text.trim(),
            password.text.trim(),
          );
      //save authentocated user data in firebase firestore
      final newUser = UserModel(
        id: userCredential.user!.uid,
        email: email.text.trim(),
        firstname: firstname.text.trim(),
        lastname: lastname.text.trim(),
        phonenumber: phonenumber.text.trim(),
        profilepicture: '',
        username: username.text.trim(),
      );

      final userRepository = Get.put(UserRepository());
      await userRepository.saveuserRecord(newUser);

      //show success messsageeeeeeee
      TLoaders.successsnackbar(
        title: 'Congratulations',
        message: 'Your Account has been Created:Verify Email to Continue',
      );
      //move to verify email screen
      Get.to(() => VerifyEmail(email: email.text.trim()));
    } catch (e) {
      Tfullscreen_Loader.stoploading();
      ////show some Gneric error to the user
      TLoaders.errorSnackBar(title: 'oh snap!', message: e.toString());
    }
  }
}
