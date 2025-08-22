import 'package:finalproject/common/widgets/REVIEW_screen/rating_star.dart';
import 'package:finalproject/common/widgets/round_container/Round_container.dart';
import 'package:finalproject/utilities/constants/colors.dart';
import 'package:finalproject/utilities/constants/size.dart';
import 'package:flutter/material.dart';
import 'package:readmore/readmore.dart';

class TuserReview extends StatelessWidget {
  const TuserReview({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                CircleAvatar(
                  backgroundImage: AssetImage('assets/products/boy.png'),
                ),
                SizedBox(width: TSizes.spaceBottomItems),
                Text(
                  'Saran kumaran',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
              ],
              // 2nd row to create a more icon
            ),
            IconButton(onPressed: () {}, icon: Icon(Icons.more_vert)),
          ],
        ),
        SizedBox(width: TSizes.spaceBottomItems),

        //reviewsssssssss------------
        Row(
          children: [
            TRating_STAR_INDICATOR(rating: 4),
            SizedBox(width: TSizes.spaceBottomItems),
            Text('01 nov,2024', style: Theme.of(context).textTheme.bodyMedium),
          ],
        ),
        SizedBox(height: TSizes.spaceBottomItems),
        ReadMoreText(
          'The user-Interface of the app is quite intutive,i was able to navigate and make purchases and seamlessly,great Job!',
          trimLines: 1,
          trimMode: TrimMode.Line,
          trimExpandedText: 'Show Less',
          trimCollapsedText: 'Read More',
          moreStyle: TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.bold,
            color: TColors.primary,
          ),
          lessStyle: TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.bold,
            color: TColors.primary,
          ),
        ),
        SizedBox(height: TSizes.spaceBottomItems),
        //----------------company Review------------
        TRoundContainer(
          radius: 2,
          bordercolor: Colors.transparent,
          backgroundcolor: Colors.grey.shade300,
          child: Padding(
            padding: EdgeInsets.all(TSizes.md),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Saran Store',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    Text(
                      '02 Nov,2024',
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  ],
                ),
                SizedBox(height: TSizes.spaceBottomItems),
                ReadMoreText(
                  'The user-Interface of the app is quite intutive,i was able to navigate and make purchases and seamlessly,great Job!',
                  trimLines: 1,
                  trimMode: TrimMode.Line,
                  trimExpandedText: 'Show Less',
                  trimCollapsedText: 'Read More',
                  moreStyle: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: TColors.primary,
                  ),
                  lessStyle: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: TColors.primary,
                  ),
                ),
              ],
            ),
          ),
        ),
        SizedBox(height: TSizes.spaceBottomSections),
      ],
    );
  }
}
