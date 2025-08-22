import 'package:finalproject/utilities/constants/colors.dart';
import 'package:finalproject/utilities/constants/size.dart';
import 'package:finalproject/utilities/helpers/helperr_functions.dart';
import 'package:flutter/material.dart';

class TSEARCHBAR extends StatelessWidget {
  const TSEARCHBAR({
    super.key,
    required this.icons,
    this.showbackground = true,
    this.showborder = true,
    required this.text,
    required this.padding,
  });
  final String text;
  final IconData? icons;
  final bool showbackground, showborder;
  final EdgeInsetsGeometry padding;
  @override
  Widget build(BuildContext context) {
    final dark = THelperfunctions.isDrakMode(context);
    return Padding(
      padding: padding,
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.all(TSizes.md),
        decoration: BoxDecoration(
          color:
              showbackground
                  ? dark
                      ? TColors.Dark
                      : TColors.LIGHT
                  : Colors.transparent,
          borderRadius: BorderRadius.circular(TSizes.cardRadiusMd),
          border: showborder ? Border.all(color: TColors.grey) : null,
        ),
        child: Row(
          children: [
            Icon(icons, color: TColors.darkgrey),
            SizedBox(width: 10),
            Text(text, style: Theme.of(context).textTheme.bodyMedium),
          ],
        ),
      ),
    );
  }
}
