import 'package:finalproject/utilities/Animation_Loaders/animation_loader.dart';
import 'package:finalproject/utilities/constants/colors.dart';
import 'package:finalproject/utilities/helpers/helperr_functions.dart';
import 'package:flutter/material.dart';
import 'package:get/get_navigation/get_navigation.dart';
import 'package:get/utils.dart';

class Tfullscreen_Loader {
  // open a full-screen loading dialog with a given text and aimation
  // this method doesnt return anything

  //parameters
  //----text;the text displayed in the loading dialog
  //----animation---the lottie animation to be shown

  static void openloadingDialog(String text, String animation) {
    showDialog(
      context: Get.overlayContext!,//--use get.overlaycontext for overlay dialogs
      barrierDismissible:
          false, ////the dialog cant be dismissed by tapping outside it
      builder:
          (_) => PopScope(
            canPop: false, /////diable popup with back button
            child: Container(
              width: double.infinity,
              height: double.infinity,
              color:
                  THelperfunctions.isDrakMode(Get.context!)
                      ? TColors.Dark
                      : TColors.white,
              child: Column(
                children: [
                  SizedBox(height: 250), //adjusting spacing as needed,
                  TanimationLoader(text: text, animation: animation),
                ],
              ),
            ),
          ),
    );
  }
  //-------Stop the currently opn loading dialoggg

  //this method doesnt retun anythinggg
  static stoploading() {
    Navigator.of(
      Get.overlayContext!,
    ).pop(); //---close the dialog using the navigator
  }
}
