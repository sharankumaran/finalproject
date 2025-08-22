import 'package:finalproject/ADDRESSES_SCREEN/Each_Adrresses/TSingle_Address.dart';
import 'package:finalproject/ADDRESSES_SCREEN/TADD_new_Address.dart';
import 'package:finalproject/common/widgets/app_bar/Tapp_bar.dart';
import 'package:finalproject/utilities/constants/colors.dart';
import 'package:finalproject/utilities/constants/size.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

class TuserAddressScreen extends StatelessWidget {
  const TuserAddressScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () => Get.to(TaddNewAddress()),
        backgroundColor: TColors.primary,
        child: Icon(Iconsax.add, color: Colors.white),
      ),
      appBar: TAppBar(
        showbackarrow: true,
        title: Text(
          'Addresses',
          style: Theme.of(context).textTheme.headlineMedium,
        ),
      ),
      //-----------body of the address screen-------
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(TSizes.defaultspace),
          child: Column(
            children: [
              Tsingle_Address(selectedAddress: true),
              Tsingle_Address(selectedAddress: false),
            ],
          ),
        ),
      ),
    );
  }
}
