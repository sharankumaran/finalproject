import 'package:finalproject/common/widgets/round_container/Round_container.dart';
import 'package:finalproject/utilities/constants/colors.dart';
import 'package:finalproject/utilities/constants/size.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

class OrderList extends StatelessWidget {
  const OrderList({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      shrinkWrap: true,
      itemCount: 5,
      separatorBuilder:
          (context, index) => SizedBox(height: TSizes.spaceBottomItems),
      itemBuilder:
          (_, index) => TRoundContainer(
            padding: EdgeInsets.all(TSizes.md),
            radius: 5,
            bordercolor: Colors.transparent,
            showborder: true,
            backgroundcolor: Colors.grey.shade300,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                //------row 1
                Row(
                  children: [
                    //1-----icon
                    Icon(Iconsax.ship),
                    SizedBox(width: TSizes.spaceBottomItems / 2),

                    //2----status &&& date---
                    Expanded(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Processing',
                            style: Theme.of(context).textTheme.bodyLarge!.apply(
                              color: TColors.primary,
                              fontWeightDelta: 1,
                            ),
                          ),
                          Text(
                            '07 Nov 2025',
                            style: Theme.of(context).textTheme.headlineSmall,
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      onPressed: () {},
                      icon: Icon(Iconsax.arrow_right_34, size: TSizes.iconMd),
                    ),
                  ],
                ),
                SizedBox(height: TSizes.spaceBottomItems),
                //-------row 222222222
                Row(
                  //-----wrap with another row
                  children: [
                    Expanded(
                      child: Row(
                        children: [
                          //1-----icon
                          Icon(Iconsax.ship),
                          SizedBox(width: TSizes.spaceBottomItems / 2),

                          //2----status &&& date---
                          Expanded(
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Order',
                                  style:
                                      Theme.of(context).textTheme.labelMedium,
                                ),
                                Text(
                                  '[#256789]',
                                  style:
                                      Theme.of(context).textTheme.titleMedium,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    //------------------
                    Expanded(
                      child: Row(
                        children: [
                          //1-----icon
                          Icon(Iconsax.calendar),
                          SizedBox(width: TSizes.spaceBottomItems / 2),

                          //2----status &&& date---
                          Expanded(
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Shipping Date',
                                  style:
                                      Theme.of(context).textTheme.labelMedium,
                                ),
                                Text(
                                  '03 Feb 2025',
                                  style:
                                      Theme.of(context).textTheme.titleMedium,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
    );
  }
}
