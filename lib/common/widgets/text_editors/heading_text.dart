import 'package:flutter/material.dart';

class TsectionTEXTheading extends StatelessWidget {
  const TsectionTEXTheading({
    super.key,
    this.buttontitle = 'View All',
    this.onPressed,
    this.showactionbutton = true,
    this.textcolor,
    required this.title,
    this.overflow = TextOverflow.ellipsis,
  });
  final Color? textcolor;
  final bool showactionbutton;
  final String title, buttontitle;
  final void Function()? onPressed;
  final TextOverflow overflow;
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,

          style: Theme.of(
            context,
          ).textTheme.titleMedium!.apply(color: textcolor),

          maxLines: 1,
          overflow: overflow,
        ),
        SizedBox(width: 40),
        if (showactionbutton)
          TextButton(onPressed: onPressed, child: Text(buttontitle)),
      ],
    );
  }
}
