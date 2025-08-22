import 'package:finalproject/common/widgets/round_container/Round_container.dart';
import 'package:finalproject/utilities/constants/colors.dart';
import 'package:finalproject/utilities/constants/size.dart';
import 'package:finalproject/utilities/helpers/helperr_functions.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

class Tsingle_Address extends StatelessWidget {
  const Tsingle_Address({super.key, required this.selectedAddress});
  final bool selectedAddress;
  @override
  Widget build(BuildContext context) {
    final dark = THelperfunctions.isDrakMode(context);
    return TRoundContainer(
      padding: EdgeInsets.all(TSizes.md),
      radius: 2,
      bordercolor: Colors.transparent,
      width: double.infinity,
      showborder: true,
      backgroundcolor:
          selectedAddress
              ? TColors.primary.withOpacity(0.5)
              : Colors.transparent,
      margin: EdgeInsets.only(bottom: TSizes.spaceBottomItems),
      child: Stack(
        children: [
          Positioned(
            right: 5,
            top: 0,
            child: Icon(
              selectedAddress ? Iconsax.tick_circle5 : null,
              color:
                  selectedAddress
                      ? dark
                          ? TColors.LIGHT
                          : TColors.Dark
                      : null,
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Saran kumaran',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.titleMedium,
              ),

              SizedBox(height: TSizes.sm / 2),
              Text(
                '(+91) 8300608413',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              SizedBox(height: TSizes.sm / 2),
              Text(
                '8h David Illam shenbagavana Street Tirunelveli',
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                softWrap: true,
                style: Theme.of(context).textTheme.titleMedium,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
