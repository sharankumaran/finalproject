import 'package:finalproject/utilities/constants/enums.dart';
import 'package:flutter/material.dart';

// ignore: camel_case_types
class TBRAND_title_without_icon extends StatelessWidget {
  const TBRAND_title_without_icon({
    super.key,
    this.brandtextsizes = Textsizes.small,
    this.color,
    this.maxlines = 1,
    this.textAlign,
    required this.title,
  });

  final Color? color;
  final String? title;
  final int maxlines;
  final TextAlign? textAlign;
  final Textsizes brandtextsizes;

  @override
  Widget build(BuildContext context) {
    return Text(
      title!,
      textAlign: textAlign,
      //check which brand size is required and set that styleeeeeeee
      style:
          brandtextsizes == Textsizes.small
              ? Theme.of(context).textTheme.labelMedium!.apply(color: color)
              : brandtextsizes == Textsizes.medium
              ? Theme.of(context).textTheme.bodyMedium!.apply(color: color)
              : brandtextsizes == Textsizes.large
              ? Theme.of(context).textTheme.titleLarge!.apply(color: color)
              : Theme.of(context).textTheme.bodyMedium!.apply(color: color),
      overflow: TextOverflow.ellipsis,
      maxLines: maxlines,
    );
  }
}
