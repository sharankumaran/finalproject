import 'package:finalproject/common/styles/spacing_style.dart';
import 'package:finalproject/common/widgets/form_divider.dart';
import 'package:finalproject/common/widgets/social_buttons.dart';
import 'package:finalproject/features/authentication/screens/login%20page/login_form.dart';
import 'package:finalproject/features/authentication/screens/login%20page/login_header.dart';
import 'package:finalproject/utilities/constants/size.dart';
import 'package:finalproject/utilities/constants/text_strings.dart';
import 'package:finalproject/utilities/helpers/helperr_functions.dart';
import 'package:flutter/material.dart';
import 'package:get/utils.dart';

class Login extends StatelessWidget {
  const Login({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = THelperfunctions.isDrakMode(context);
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: TSpacingstyle.paddingwithAppBarHeight,
          child: Column(
            children: [
              //logo title //subtitleeee
              TLoginHeader(),
              //formmmmmmmmmmmmmmmmmmmmm
              Padding(
                padding: EdgeInsets.symmetric(
                  vertical: TSizes.spaceBottomSections,
                ),
                child: TLoginForm(),
              ),

              //dividerrrrrrrrrrrrrrrrr
              TFormDivider(
                dark: dark,
                dividertext: TTexts.orsigninwith.capitalize!,
              ),
              SizedBox(height: TSizes.spaceBottomSections),
              //footeerrrrrrrrrrrrrrrrrrrrrrrrrr
              TsocialButtons(),
            ],
          ),
        ),
      ),
    );
  }
}
