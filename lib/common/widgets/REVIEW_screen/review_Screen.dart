import 'package:finalproject/common/widgets/REVIEW_screen/rating_indicator.dart';
import 'package:finalproject/common/widgets/REVIEW_screen/rating_star.dart';
import 'package:finalproject/common/widgets/USER_REVIEW_card/Tuser_review.dart';
import 'package:finalproject/common/widgets/app_bar/Tapp_bar.dart';
import 'package:finalproject/utilities/constants/size.dart';
import 'package:flutter/material.dart';

class TReviewScreen extends StatelessWidget {
  const TReviewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      //-------app barrr--------
      appBar: TAppBar(title: Text('Reviews & Ratings'), showbackarrow: true),

      //bodyyy----------
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(TSizes.defaultspace),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Ratings and reviews are verified and are from people and use the same type of device that you use ',
              ),
              SizedBox(height: TSizes.spaceBottomItems),

              //overall product ratingsssssssssssss
              Row(
                //-------------1st number text-------
                children: [
                  Expanded(
                    flex: 3,
                    child: Text(
                      '4.8',
                      style: Theme.of(context).textTheme.displayLarge,
                    ),
                  ),
                  Expanded(
                    flex: 7,
                    child: Column(
                      children: [
                        //---------2nd column blue rating indicator
                        TRatingProgressIndicator(text: '5', value: 1.0),
                        TRatingProgressIndicator(text: '4', value: 0.8),
                        TRatingProgressIndicator(text: '3', value: 0.6),
                        TRatingProgressIndicator(text: '2', value: 0.4),
                        TRatingProgressIndicator(text: '1', value: 0.2),
                      ],
                    ),
                  ),
                ],
              ),
              //------rating starrrrrr---------
              TRating_STAR_INDICATOR(rating: 3.5),
              Text('12,611', style: Theme.of(context).textTheme.bodySmall),
              SizedBox(height: TSizes.spaceBottomSections),

              //user---review ------list
              TuserReview(),
              TuserReview(),
              TuserReview(),
            ],
          ),
        ),
      ),
    );
  }
}
