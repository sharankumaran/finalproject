import 'package:finalproject/utilities/constants/colors.dart';
import 'package:finalproject/utilities/constants/size.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class TanimationLoader extends StatelessWidget {
  //default constructor for the animation loader widget

  //-parametrs-------
  //---text;the text to be displayed below the animation
  //--animation;the path to the lottie animation file
  //--show action;whether to show an action button below the text
  //--action text--the text to be dsiplayed on action button
  //--onactionpressed--callback function to be executed when the action button is presssed

  const TanimationLoader({
    super.key,
    required this.text,
    required this.animation,
    this.showaction = false,
    this.actiontext,
    this.onactionpressed,
  });

  final String text;
  final String animation;
  final bool showaction;
  final String? actiontext;
  final VoidCallback? onactionpressed;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        children: [
          ///----------DISPLAY LOTTIE ANIMATIONNN--------
          Lottie.asset(
            animation,
            width: MediaQuery.of(context).size.width * 0.8,
          ),
          SizedBox(height: TSizes.defaultspace),
          Text(
            text,
            style: Theme.of(context).textTheme.bodyMedium,
            textAlign: TextAlign.center,
          ),
          SizedBox(height: TSizes.defaultspace),
          showaction
              ? SizedBox(
                width: 250,
                child: OutlinedButton(
                  onPressed: onactionpressed,
                  child: Text(
                    actiontext!,
                    style: Theme.of(
                      context,
                    ).textTheme.bodyMedium!.apply(color: TColors.LIGHT),
                  ),
                ),
              )
              : SizedBox(),
        ],
      ),
    );
  }
}
