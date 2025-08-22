import 'package:finalproject/data/repositiories/forgetpassword_controller.dart';
import 'package:finalproject/features/authentication/screens/login%20page/login.dart';
import 'package:finalproject/utilities/constants/size.dart';
import 'package:finalproject/utilities/constants/text_strings.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:lottie/lottie.dart';

class ResetPassword extends StatelessWidget {
  const ResetPassword({super.key, required this.email});
  final String email;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        actions: [
          IconButton(
            onPressed: () => Get.back(),
            icon: Icon(CupertinoIcons.clear),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(TSizes.defaultspace),
          child: Column(
            children: [
              //imageeeeeeeeeeeeeeeeeeee
              Lottie.asset('assets/icons/Animation - 1751771animation.json'),
              SizedBox(height: TSizes.spaceBottomItems),
              //title and subtitleeeeeeeeeeee
              Text(
                TTexts.changeyourpasswordtitle,
                style: TextTheme.of(context).headlineSmall,
                textAlign: TextAlign.center,
              ),
              SizedBox(height: TSizes.spaceBottomItems),
              Text(
                TTexts.changeyourpasswordSUBtitle,
                style: TextTheme.of(context).labelMedium,
                textAlign: TextAlign.center,
              ),
              SizedBox(height: TSizes.spaceBottomItems),
              //buttonsssssssssssssss
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
                  onPressed: () => Get.offAll(() => Login()),
                  child: Text('Done', style: TextStyle(color: Colors.white)),
                ),
              ),
              SizedBox(height: 5),
              SizedBox(
                width: double.infinity,
                child: TextButton(
                  onPressed:
                      () => ForgetpasswordController.instance
                          .resendPasswordResetemail(email),
                  child: Text('Resend Email'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
