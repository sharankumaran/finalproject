import 'package:finalproject/features/authentication/screens/login%20page/login.dart';
import 'package:finalproject/utilities/constants/size.dart';
import 'package:finalproject/utilities/constants/text_strings.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';

class SucessEmail extends StatelessWidget {
  const SucessEmail({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(TSizes.defaultspace),
          child: Column(
            children: [
              Lottie.asset('assets/icons/Animation - 1751771551008.json'),

              //title and subtitleeeeeeeeeeeeeee
              Text(
                'Your Account Succesfully Created!',
                style: Theme.of(context).textTheme.headlineSmall,
                textAlign: TextAlign.center,
              ),
              SizedBox(height: TSizes.spaceBottomItems),
              Text(
                TTexts.confirmmailSUBtitle,
                style: Theme.of(context).textTheme.labelSmall,
                textAlign: TextAlign.center,
              ),
              SizedBox(height: TSizes.spaceBottomSections),
              //buttonsssssssssssssssss
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
                  onPressed: () => Get.to(Login()),
                  child: Text(
                    'Continue',
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
