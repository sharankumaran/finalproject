import 'package:finalproject/common/widgets/form_divider.dart';
import 'package:finalproject/common/widgets/social_buttons.dart';
import 'package:finalproject/features/authentication/screens/singup_page/signup_form.dart';
import 'package:finalproject/utilities/constants/size.dart';
import 'package:finalproject/utilities/constants/text_strings.dart';
import 'package:finalproject/utilities/helpers/helperr_functions.dart';
import 'package:flutter/material.dart';
import 'package:get/get_utils/get_utils.dart';

class SignupPage extends StatelessWidget {
  const SignupPage({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = THelperfunctions.isDrakMode(context);
    return Scaffold(
      appBar: AppBar(),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(TSizes.defaultspace),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              //titleeeeeeeeeeeeeeeeee
              Text(
                TTexts.signuptitle,
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              SizedBox(height: TSizes.spaceBottomSections),

              //formmmmmmmmmmmmmmmmmmmmmmmmmmmm
              signup_form(dark: dark),

              ///
              SizedBox(height: 5),
              //dividerrrrrrrrrrrrrr
              TFormDivider(
                dark: dark,
                dividertext: TTexts.orsigninwith.capitalize!,
              ),
              SizedBox(height: 11),
              //social buttonssssssssssssss
              TsocialButtons(),
            ],
          ),
        ),
      ),
    );
  }
}
