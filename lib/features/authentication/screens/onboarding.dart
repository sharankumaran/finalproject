import 'package:finalproject/features/authentication/controllers.onboarding/onboarding_controller.dart';
import 'package:finalproject/utilities/constants/colors.dart';
import 'package:finalproject/utilities/constants/size.dart';
import 'package:finalproject/utilities/constants/text_strings.dart';
import 'package:finalproject/utilities/device/device_utility.dart';
import 'package:finalproject/utilities/helpers/helperr_functions.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class Onboarding extends StatelessWidget {
  const Onboarding({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(OnboardingController());
    final dark = THelperfunctions.isDrakMode(context);
    final dark1 = THelperfunctions.isDrakMode(context);
    return Scaffold(
      body: Stack(
        children: [
          //horizontal scrollable pagesssss
          PageView(
            controller: controller.pageController,
            onPageChanged: controller.updatePageIndicator,
            children: [
              Padding(
                padding: EdgeInsets.all(TSizes.defaultspace),
                child: Column(
                  children: [
                    Lottie.asset(
                      "assets/images/Animation - 1749372622431.json",
                      height: 500,
                    ),
                    Text(
                      TTexts.onBoardingTtile1,
                      style: Theme.of(context).textTheme.headlineMedium,
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(height: TSizes.spaceBottomItems),
                    Text(
                      TTexts.onboardingSubTitle1,
                      style: Theme.of(context).textTheme.bodySmall,
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),

              ///2ND PAGE IEWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWW
              Padding(
                padding: EdgeInsets.all(TSizes.defaultspace),
                child: Column(
                  children: [
                    Lottie.asset(
                      "assets/images/Animation - 1749371543997.json",
                      height: 500,
                    ),
                    Text(
                      TTexts.onBoardingTtile1,
                      style: Theme.of(context).textTheme.headlineMedium,
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(height: TSizes.spaceBottomItems),
                    Text(
                      TTexts.onboardingSubTitle1,
                      style: Theme.of(context).textTheme.bodySmall,
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
              //3RD PAGE VIEWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWW
              Padding(
                padding: EdgeInsets.all(TSizes.defaultspace),
                child: Column(
                  children: [
                    Lottie.asset(
                      "assets/images/Animation - 1749365123108.json",
                      height: 500,
                    ),
                    Text(
                      TTexts.onBoardingTtile1,
                      style: Theme.of(context).textTheme.headlineMedium,
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(height: TSizes.spaceBottomItems),
                    Text(
                      TTexts.onboardingSubTitle1,
                      style: Theme.of(context).textTheme.bodySmall,
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            ],
          ),
          //skipppppppppppppppp buttonnnnnnnnnnnnnnnnnnnn
          Positioned(
            top: TDeviceUtility.getAppBarHeight(),
            right: TSizes.defaultspace,
            child: TextButton(
              onPressed: () => OnboardingController.instance.skippage(),
              child: Text('Skip'),
            ),
          ),
          //dot navigation smooth indicatorrrrrrrrrrrrrr
          Positioned(
            bottom: TDeviceUtility.getbottomNavigationBarHeight() + 25,
            left: TSizes.defaultspace,
            child: SmoothPageIndicator(
              controller: controller.pageController,
              onDotClicked: controller.dotNavigationClick,
              count: 3,
              effect: ExpandingDotsEffect(
                activeDotColor: dark ? TColors.LIGHT : TColors.Dark,
                dotHeight: 5,
              ),
            ),
          ),
          //circular buttonnnnnnnnnnn// nexttttttttttttt buttonnnnn
          Positioned(
            bottom: 70,
            right: TSizes.defaultspace,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                shape: CircleBorder(),
                iconColor: Colors.black,
                backgroundColor: Colors.blueAccent,
              ),
              onPressed: () => OnboardingController.instance.nextpage(),

              child: Icon(Icons.keyboard_arrow_right_rounded),
            ),
          ),
        ],
      ),
    );
  }
}
