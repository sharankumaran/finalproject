
import 'package:finalproject/data/repositiories/forgetpassword_controller.dart';
import 'package:finalproject/utilities/constants/size.dart';
import 'package:finalproject/utilities/constants/text_strings.dart';
import 'package:finalproject/utilities/validators/validation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

class ForgotPassword extends StatelessWidget {
  const ForgotPassword({super.key});

  @override
  Widget build(BuildContext context) {
    final Controller = Get.put(ForgetpasswordController());
    return Scaffold(
      appBar: AppBar(),
      body: Padding(
        padding: EdgeInsets.all(TSizes.defaultspace),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            //headingsssssssssssssssssss
            Text(
              TTexts.forgetpasswordtitle,
              style: TextTheme.of(context).headlineMedium,
            ),
            SizedBox(height: TSizes.spaceBottomItems),
            Text(
              TTexts.forgetpasswordSUBtitle,
              style: TextTheme.of(context).labelMedium,
            ),
            SizedBox(height: TSizes.spaceBottomSections),

            //text fieldddddddddddddd
            Form(
              key: Controller.forgetpasswordFormkey,

              child: TextFormField(
                controller: Controller.email,
                validator: TValidation.validateEMAIL,
                decoration: InputDecoration(
                  enabledBorder: OutlineInputBorder(),
                  focusedBorder: OutlineInputBorder(),
                  labelText: TTexts.email,
                  prefixIcon: Icon(Iconsax.direct_right),
                ),
              ),
            ),
            SizedBox(height: TSizes.spaceBottomSections),
            //submitttttt buttonnnnnnnnnnnnnnn
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
                onPressed: () => Controller.sendpasswordResetMail(),
                child: Text('Submit', style: TextStyle(color: Colors.white)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
