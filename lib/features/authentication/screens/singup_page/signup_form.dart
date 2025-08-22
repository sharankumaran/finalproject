import 'package:finalproject/data/repositiories/signup_controller.dart';
import 'package:finalproject/utilities/constants/colors.dart';
import 'package:finalproject/utilities/constants/size.dart';
import 'package:finalproject/utilities/constants/text_strings.dart';
import 'package:finalproject/utilities/validators/validation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

class signup_form extends StatelessWidget {
  const signup_form({super.key, required this.dark});

  final bool dark;

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(SignupController());
    return Form(
      key: controller.signupformKey,
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: TextFormField(
                  controller: controller.firstname,
                  validator:
                      (value) =>
                          TValidation.validateEmptyText('First name', value),
                  expands: false,
                  decoration: InputDecoration(
                    enabledBorder: OutlineInputBorder(),
                    focusedBorder: OutlineInputBorder(),
                    labelText: TTexts.firstname,
                    labelStyle: TextStyle(fontSize: TSizes.fontsizeSm),
                    prefixIcon: Icon(Iconsax.user),
                  ),
                ),
              ),
              SizedBox(width: TSizes.spaceBottomInputfields),
              Expanded(
                child: TextFormField(
                  validator:
                      (value) =>
                          TValidation.validateEmptyText('Last name', value),
                  controller: controller.lastname,
                  expands: false,
                  decoration: InputDecoration(
                    enabledBorder: OutlineInputBorder(),
                    focusedBorder: OutlineInputBorder(),
                    labelText: TTexts.lastname,
                    labelStyle: TextStyle(fontSize: TSizes.fontsizeSm),
                    prefixIcon: Icon(Iconsax.user),
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: TSizes.spaceBottomInputfields),

          //user nameeeeeeeeeeeeeeee
          TextFormField(
            controller: controller.username,
            validator:
                (value) => TValidation.validateEmptyText('username', value),
            expands: false,
            decoration: InputDecoration(
              enabledBorder: OutlineInputBorder(),
              focusedBorder: OutlineInputBorder(),
              labelText: TTexts.username,
              prefixIcon: Icon(Iconsax.user_edit),
            ),
          ),

          SizedBox(height: TSizes.spaceBottomInputfields),

          //emailllllllllllllllllll
          TextFormField(
            validator: (value) => TValidation.validateEMAIL(value),
            controller: controller.email,
            decoration: InputDecoration(
              enabledBorder: OutlineInputBorder(),
              focusedBorder: OutlineInputBorder(),
              labelText: TTexts.email,
              prefixIcon: Icon(Iconsax.direct),
            ),
          ),

          SizedBox(height: TSizes.spaceBottomInputfields),

          //phone numberrrrrrrrrrrrrrrrr
          TextFormField(
            validator: (value) => TValidation.validatePhoneNumber(value),
            controller: controller.phonenumber,
            decoration: InputDecoration(
              enabledBorder: OutlineInputBorder(),
              focusedBorder: OutlineInputBorder(),
              labelText: TTexts.phonenumber,
              prefixIcon: Icon(Iconsax.call),
            ),
          ),

          SizedBox(height: TSizes.spaceBottomInputfields),

          //passwordddddddddddddd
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

          SizedBox(height: TSizes.spaceBottomInputfields),

          //terms and conditions checkboxxxxxxxxxxxxxx
          Row(
            children: [
              Column(
                children: [
                  SizedBox(
                    width: 20,
                    child: Obx(
                      () => Checkbox(
                        value: controller.privacypolicy.value,
                        onChanged:
                            (Value) =>
                                controller.privacypolicy.value =
                                    !controller.privacypolicy.value,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(width: 5),
              Text.rich(
                TextSpan(
                  children: [
                    TextSpan(
                      text: '${TTexts.iagreeto} ',
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                    TextSpan(
                      text: '${TTexts.privacypolicy}   ',
                      style: Theme.of(context).textTheme.bodyMedium!.apply(
                        color: dark ? TColors.white : TColors.primary,
                        decoration: TextDecoration.underline,
                        decorationColor: dark ? TColors.white : TColors.primary,
                      ),
                    ),
                    TextSpan(
                      text: '${TTexts.and}  ',
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                    TextSpan(
                      text: TTexts.termsofuse,
                      style: Theme.of(context).textTheme.bodyMedium!.apply(
                        color: dark ? TColors.white : TColors.primary,
                        decoration: TextDecoration.underline,
                        decorationColor: dark ? TColors.white : TColors.primary,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: 10),

          //sign up buttonnnnnnnnnnnnnnnnnn
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                iconColor: Colors.blueAccent,
              ),
              onPressed: () => controller.signup(),
              child: Text(
                TTexts.createaccount,
                style: TextStyle(color: Colors.white),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
