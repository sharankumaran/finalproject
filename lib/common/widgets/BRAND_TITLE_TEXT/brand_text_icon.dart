import 'package:finalproject/common/widgets/BRAND_TITLE_TEXT/Brand_title-without_icon.dart';
import 'package:finalproject/utilities/constants/colors.dart';
import 'package:finalproject/utilities/constants/enums.dart';
import 'package:finalproject/utilities/constants/size.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

class TBRAND_Title_TEXT extends StatelessWidget {
  const TBRAND_Title_TEXT({
    super.key,
    this.iconcolor = Colors.lightBlue,
    this.maxline = 1,
    this.textalign = TextAlign.center,
    this.textcolor,
    this.textsizess = Textsizes.small,
    required this.title,
  });

  final String title;
  final int maxline;
  final Color? textcolor, iconcolor;
  final TextAlign textalign;
  final Textsizes textsizess;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Flexible(
          child: TBRAND_title_without_icon(
            title: title,
            color: textcolor,
            maxlines: maxline,
            textAlign: textalign,
            brandtextsizes: textsizess,
          ),
        ),
        SizedBox(width: TSizes.xs),
        Icon(Iconsax.verify5, color: TColors.primary, size: TSizes.iconXs),
      ],
    );
  }
}
