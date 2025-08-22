import 'package:finalproject/utilities/constants/colors.dart';
import 'package:flutter/material.dart';

class TFormDivider extends StatelessWidget {
  const TFormDivider({
    super.key,
    required this.dark,
    required this.dividertext,
  });

  final bool dark;
  final String dividertext;
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Flexible(
          child: Divider(
            color: dark ? TColors.darkgrey : TColors.grey,
            thickness: 0.5,
            indent: 70,
            endIndent: 5,
          ),
        ),
        Text(dividertext, style: Theme.of(context).textTheme.labelMedium),
        Flexible(
          child: Divider(
            color: dark ? TColors.darkgrey : TColors.grey,
            thickness: 0.5,
            indent: 5,
            endIndent: 70,
          ),
        ),
      ],
    );
  }
}
