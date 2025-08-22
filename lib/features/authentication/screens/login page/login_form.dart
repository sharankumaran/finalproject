import 'package:finalproject/data/repositiories/login_controller.dart';
import 'package:finalproject/features/authentication/screens/password_configuration/forgot_password.dart';
import 'package:finalproject/features/authentication/screens/singup_page/signup_page.dart';
import 'package:finalproject/utilities/constants/size.dart';
import 'package:finalproject/utilities/constants/text_strings.dart';
import 'package:finalproject/utilities/validators/validation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

class TLoginForm extends StatelessWidget {
  const TLoginForm({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(LoginController());
    return Form(
      key: controller.loginformkey,
      child: Column(
        children: [
          //emaillllllllllll
          TextFormField(
            controller: controller.email,
            validator: (value) => TValidation.validateEMAIL(value),
            decoration: InputDecoration(
              enabledBorder: OutlineInputBorder(),
              focusedBorder: OutlineInputBorder(),
              prefixIcon: Icon(Iconsax.direct_right),
              labelText: TTexts.email,
            ),
          ),
          SizedBox(height: TSizes.spaceBottomInputfields),
          //passwordddddddddddddddddd
          Obx(
            () => TextFormField(
              validator: (value) => TValidation.validatePASSWORD(value),
              controller: controller.password,
              obscureText: controller.hidepassword.value,
              decoration: InputDecoration(
                enabledBorder: OutlineInputBorder(),
                focusedBorder: OutlineInputBorder(),
                labelText: TTexts.password,
                prefixIcon: Icon(Iconsax.password_check),
                suffixIcon: IconButton(
                  onPressed:
                      () =>
                          controller.hidepassword.value =
                              !controller.hidepassword.value,
                  icon: Icon(
                    controller.hidepassword.value
                        ? Iconsax.eye_slash
                        : Iconsax.eye,
                  ),
                ),
              ),
            ),
          ),
          SizedBox(height: TSizes.spaceBottomInputfields / 2),

          //remembers me and forget passworddddddddddddddd
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              //remember meeeeeeeeeee
              Row(
                children: [
                  Obx(
                    () => Checkbox(
                      value: controller.rememberMe.value,
                      onChanged:
                          (value) =>
                              controller.rememberMe.value =
                                  !controller.rememberMe.value,
                    ),
                  ),
                  Text(TTexts.rememberme),
                ],
              ),
              //forget passwordddddddddddddddd
              TextButton(
                onPressed: () => Get.to(ForgotPassword()),
                child: Text(TTexts.forgotpassword),
              ),
            ],
          ),
          SizedBox(height: TSizes.spaceBottomSections),
          //sign innnnnn buttonnnnnnnnnnnnnnnnnn
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () => controller.emailandPasswordSignIn(),
              style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
              child: Text(TTexts.signin, style: TextStyle(color: Colors.white)),
            ),
          ),
          SizedBox(height: TSizes.spaceBottomItems),
          //create account buttonnnnnnnnnnnn
          SizedBox(
            width: double.infinity,
            child: OutlinedButton(
              onPressed: () => Get.to(SignupPage()),
              child: Text(
                TTexts.createaccount,
                style: TextStyle(color: Colors.black),
              ),
            ),
          ),
          SizedBox(height: TSizes.spaceBottomSections),
        ],
      ),
    );
  }
}
