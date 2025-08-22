import 'package:finalproject/common/widgets/app_bar/Tapp_bar.dart';
import 'package:finalproject/utilities/constants/size.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

class TaddNewAddress extends StatelessWidget {
  const TaddNewAddress({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: TAppBar(showbackarrow: true, title: Text('Add New Address')),
      //--------body------------
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(TSizes.defaultspace),
          child: Column(
            children: [
              Form(
                child: Column(
                  children: [
                    TextFormField(
                      decoration: InputDecoration(
                        focusedBorder: OutlineInputBorder(),
                        enabledBorder: OutlineInputBorder(),
                        prefixIcon: Icon(Iconsax.user),
                        labelText: 'Name',
                      ),
                    ),
                    SizedBox(height: TSizes.spaceBottomInputfields),
                    TextFormField(
                      decoration: InputDecoration(
                        focusedBorder: OutlineInputBorder(),
                        enabledBorder: OutlineInputBorder(),
                        prefixIcon: Icon(Iconsax.mobile),
                        labelText: 'Phone-Number',
                      ),
                    ),
                    SizedBox(height: TSizes.spaceBottomInputfields),
                    Row(
                      children: [
                        Expanded(
                          child: TextFormField(
                            decoration: InputDecoration(
                              focusedBorder: OutlineInputBorder(),
                              enabledBorder: OutlineInputBorder(),
                              prefixIcon: Icon(Iconsax.building_3),
                              labelText: 'Street',
                            ),
                          ),
                        ),
                        SizedBox(width: TSizes.spaceBottomInputfields),
                        Expanded(
                          child: TextFormField(
                            decoration: InputDecoration(
                              focusedBorder: OutlineInputBorder(),
                              enabledBorder: OutlineInputBorder(),
                              prefixIcon: Icon(Iconsax.code5),
                              labelText: 'Postal-Code',
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: TSizes.spaceBottomItems),
                    Row(
                      children: [
                        Expanded(
                          child: TextFormField(
                            decoration: InputDecoration(
                              focusedBorder: OutlineInputBorder(),
                              enabledBorder: OutlineInputBorder(),
                              prefixIcon: Icon(Iconsax.building_3),
                              labelText: 'City',
                            ),
                          ),
                        ),
                        SizedBox(width: TSizes.spaceBottomInputfields),
                        Expanded(
                          child: TextFormField(
                            decoration: InputDecoration(
                              focusedBorder: OutlineInputBorder(),
                              enabledBorder: OutlineInputBorder(),
                              prefixIcon: Icon(Iconsax.activity),
                              labelText: 'State',
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: TSizes.spaceBottomInputfields),
                    TextFormField(
                      decoration: InputDecoration(
                        focusedBorder: OutlineInputBorder(),
                        enabledBorder: OutlineInputBorder(),
                        prefixIcon: Icon(Iconsax.global),
                        labelText: 'Country',
                      ),
                    ),
                    //-----save button---------
                    SizedBox(height: TSizes.defaultspace),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.blue,
                        ),
                        onPressed: () {},
                        child: Text(
                          'Save',
                          style: TextStyle(color: Colors.white),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
