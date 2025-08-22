import 'package:finalproject/utilities/constants/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:iconsax/iconsax.dart';

class TRating_STAR_INDICATOR extends StatelessWidget {
  const TRating_STAR_INDICATOR({super.key, required this.rating});
  final double rating;
  @override
  Widget build(BuildContext context) {
    return RatingBarIndicator(
      rating: rating,
      itemSize: 22,
      unratedColor: TColors.black,
      itemBuilder: (_, __) => Icon(Iconsax.star1, color: TColors.primary),
    );
  }
}
