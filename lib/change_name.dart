import 'package:finalproject/common/widgets/app_bar/Tapp_bar.dart';
import 'package:finalproject/updatename_controller.dart';
import 'package:finalproject/utilities/constants/size.dart';
import 'package:finalproject/utilities/constants/text_strings.dart';
import 'package:finalproject/utilities/validators/validation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

class ChangeName extends StatelessWidget {
  const ChangeName({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(UpdatenameController());
    return Scaffold(
      //custom app bar
      appBar: TAppBar(
        showbackarrow: true,
        title: Text(
          'Change Name',
          style: Theme.of(context).textTheme.headlineSmall,
        ),
      ),

      body: Padding(
        padding: EdgeInsets.all(TSizes.defaultspace),
        child: Column(
          children: [
            //headingsssssssssss
            Text(
              'Use Real Name For Easy Verification.This Name Will appear Several Pages',
              style: Theme.of(context).textTheme.labelMedium,
            ),
            SizedBox(height: TSizes.spaceBottomSections),

            //text field and button
            Form(
              key: controller.updateUserNameFormkey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TextFormField(
                    controller: controller.firstname,
                    validator:
                        (value) =>
                            TValidation.validateEmptyText('FirstName', value),
                    expands: false,
                    decoration: InputDecoration(
                      labelText: TTexts.firstname,
                      prefixIcon: Icon(Iconsax.user),
                    ),
                  ),
                  SizedBox(height: TSizes.spaceBottomInputfields),
                  TextFormField(
                    controller: controller.lastname,
                    validator:
                        (value) =>
                            TValidation.validateEmptyText('LastName', value),
                    expands: false,
                    decoration: InputDecoration(
                      labelText: TTexts.lastname,
                      prefixIcon: Icon(Iconsax.user),
                    ),
                  ),
                  SizedBox(height: TSizes.spaceBottomSections),

                  //save button
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () => controller.updateUserName(),
                      child: Text('Save'),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
