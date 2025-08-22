import 'package:finalproject/utilities/constants/size.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

class BottomAddtocart extends StatelessWidget {
  const BottomAddtocart({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: TSizes.defaultspace,
        vertical: TSizes.defaultspace,
      ),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(TSizes.cardRadiusLg),
          topRight: Radius.circular(TSizes.cardRadiusLg),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Container(
                height: 40,
                width: 40,
                decoration: BoxDecoration(
                  color: Colors.black,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(Iconsax.minus, color: Colors.white),
              ),
              SizedBox(width: TSizes.spaceBottomItems),
              Text('3', style: Theme.of(context).textTheme.titleSmall),
              SizedBox(width: TSizes.spaceBottomItems),
              Container(
                height: 40,
                width: 40,
                decoration: BoxDecoration(
                  color: Colors.black,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(Iconsax.add, color: Colors.white),
              ),
            ],
          ),
          SizedBox(width: TSizes.spaceBottomItems),
          ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              padding: EdgeInsets.all(TSizes.md),
              backgroundColor: Colors.black,
              side: BorderSide(color: Colors.black),
            ),
            child: Text('Add To Cart', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }
}
