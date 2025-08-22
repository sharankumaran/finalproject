import 'package:finalproject/common/widgets/Rounded_Image/circular_image.dart';
import 'package:finalproject/common/widgets/round_container/Round_container.dart';
import 'package:finalproject/utilities/constants/colors.dart';
import 'package:finalproject/utilities/constants/size.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

class TBRAND_Card extends StatelessWidget {
  const TBRAND_Card({super.key, required this.showborder, this.onTap});
  final bool showborder;
  final void Function()? onTap;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      //container--------designnn
      child: TRoundContainer(
        radius: 10,
        bordercolor: Colors.grey,
        padding: EdgeInsets.all(TSizes.sm),
        showborder: true,
        backgroundcolor: Colors.transparent,
        child: Row(
          children: [
            //-----------icons iamgesss------------------------
            Flexible(
              child: TCIRCULAR_Image(
                image: 'assets/icons/icons8-cloth-51.png',
                padding: TSizes.sm,
              ),
            ),
            SizedBox(width: 8),
            //---------text------------
            Expanded(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        'Adidas',
                        style: Theme.of(context).textTheme.labelLarge,
                      ),
                      Icon(
                        Iconsax.verify5,
                        size: TSizes.iconSm,
                        color: TColors.primary,
                      ),
                    ],
                  ),

                  Text(
                    '256 Products',
                    style: TextStyle(fontSize: 10, fontWeight: FontWeight.w400),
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
