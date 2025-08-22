import 'package:finalproject/change_name.dart';
import 'package:finalproject/common/widgets/PROFILE_details/profile_details.dart';
import 'package:finalproject/common/widgets/Rounded_Image/Roundeed_image.dart';
import 'package:finalproject/common/widgets/app_bar/Tapp_bar.dart';
import 'package:finalproject/common/widgets/text_editors/heading_text.dart';
import 'package:finalproject/data/repositiories/user_controller.dart';
import 'package:finalproject/shimmer.dart';
import 'package:finalproject/utilities/constants/size.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Profile extends StatelessWidget {
  const Profile({super.key});

  @override
  Widget build(BuildContext context) {
    //-------------contoll key---------
    final controller = UserController.instance;
    return Scaffold(
      appBar: TAppBar(title: Text('Profile'), showbackarrow: true),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(TSizes.defaultspace),
          child: Column(
            children: [
              //profile---------pictureeeeeeeee
              Center(
                child: Column(
                  children: [
                    Obx(() {
                      bool isprofileAvailable =
                          controller.user.value.profilepicture.isNotEmpty;
                      if (controller.isprofileuploading.value) {
                        return TshimmerEffect(
                          width: 130,
                          height: 130,
                          radius: 130,
                        );
                      }

                      return TROUNDEDImage(
                        width: 70,
                        height: 70,
                        backgroundcolor: Colors.transparent,
                        borderradius: 50,
                        image:
                            isprofileAvailable
                                ? controller.user.value.profilepicture
                                : 'assets/products/9440461.jpg',
                        isnetworkimage: isprofileAvailable,
                      );
                    }),
                    TextButton(
                      onPressed: controller.updateProfilePicture,
                      child: Text('Change Profile Picture'),
                    ),
                  ],
                ),
              ),
              //detailssssssssssss-----------
              SizedBox(height: TSizes.spaceBottomItems / 2),
              Divider(),
              SizedBox(height: TSizes.spaceBottomItems),
              //------heading Profile-----------------
              TsectionTEXTheading(
                title: 'Profile Information',
                showactionbutton: false,
              ),
              SizedBox(height: TSizes.spaceBottomItems),
              //-------------detailsss-------
              PROFILE_Details(
                onpressed:
                    () => Get.to(
                      ChangeName(),
                    ), ////////move to change user nameeeee

                title: 'Name',
                value: controller.user.value.fullname,
              ),
              PROFILE_Details(
                onpressed: () {},
                title: 'Username',
                value: controller.user.value.username,
              ),
              SizedBox(height: TSizes.spaceBottomItems / 2),
              Divider(),
              SizedBox(height: TSizes.spaceBottomItems),
              //-------------Heading Personal Infooooooooo---------
              TsectionTEXTheading(
                title: 'Personal Information',
                showactionbutton: false,
              ),
              SizedBox(height: TSizes.spaceBottomItems),
              /////----------personal details-----------
              PROFILE_Details(
                onpressed: () {},
                title: 'User-Id',
                value: controller.user.value.id,
              ),
              PROFILE_Details(
                onpressed: () {},
                title: 'E-Mail',
                value: controller.user.value.email,
              ),
              PROFILE_Details(
                onpressed: () {},
                title: 'Phone_Number',
                value: controller.user.value.phonenumber,
              ),
              PROFILE_Details(onpressed: () {}, title: 'Gender', value: 'Male'),
              PROFILE_Details(
                onpressed: () {},
                title: 'Date-of-Birth',
                value: '30 May 2002',
              ),
              Divider(),
              SizedBox(height: TSizes.spaceBottomItems),

              Center(
                child: TextButton(
                  onPressed: () => controller.deleteAccountWarningPopUp(),
                  child: Text(
                    'Delete Account',
                    style: TextStyle(color: Colors.red),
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
