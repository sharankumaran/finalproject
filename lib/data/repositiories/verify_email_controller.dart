import 'dart:async';

import 'package:finalproject/data/repositiories/Authentication_Repository.dart';
import 'package:finalproject/features/shop/screens/SUCCESS_screens/success_screen.dart';
import 'package:finalproject/utilities/pop_ups/loaders.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';

class VerifyEmailController extends GetxController {
  static VerifyEmailController get instance => Get.find();

  //send email whenever verify screen appears & set timer for auto redirect
  @override
  void onInit() {
    sendemailverification();
    settimerForAutoRedirect();
    checkEmailVerificationStatus();
    super.onInit();
  }

  //send email verification link
  sendemailverification() async {
    try {
      await AuthenticationRepository.instance.sendEmailverification();
      TLoaders.successsnackbar(
        title: 'Email-Sent',
        message: 'Please Check your inbox and verify your email',
      );
    } catch (e) {
      TLoaders.errorSnackBar(title: 'oh Snap!', message: e.toString());
    }
  }

  // timer to automatically redirect email verification
  settimerForAutoRedirect() {
    Timer.periodic(Duration(seconds: 1), (timer) async {
      await FirebaseAuth.instance.currentUser?.reload();
      // ignore: non_constant_identifier_names
      final user = FirebaseAuth.instance.currentUser;
      if (user?.emailVerified ?? false) {
        timer.cancel();
        Get.off(
          () => SuccessScreen(
            image: 'assets/icons/Success animation.json',
            onpressed: () => AuthenticationRepository.instance.screenRedirect(),
            subtitle:
                'Congratulations!,Welcome to the Ultimate Shopping Destination,Your Account is Created',
            title: 'Your Account Was succesfully Created',
          ),
        );
      }
    });
  }

  //maunally check if email verified
  checkEmailVerificationStatus() async {
    final currentUser = FirebaseAuth.instance.currentUser;
    if (currentUser != null && currentUser.emailVerified) {
      await currentUser.sendEmailVerification();
      Get.off(
        () => SuccessScreen(
          image: 'assets/images/7618679.jpg',
          onpressed: () => AuthenticationRepository.instance.screenRedirect(),
          subtitle:
              'Welcome to the Ultimate Shopping Destination,Your Account is Created ',
          title: 'Your Account was Succesfully Created',
        ),
      );
    }
  }
}
