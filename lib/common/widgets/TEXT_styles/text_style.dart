import 'package:flutter/material.dart';

class TProductTitle extends StatelessWidget {
  const TProductTitle({
    super.key,
    this.maxlines = 2,
    this.smallsize = false,
    this.textAlign,
    required this.title,
  });

  final String title;
  final bool smallsize;
  final int maxlines;
  final TextAlign? textAlign;
  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style:
          smallsize
              ? Theme.of(context).textTheme.labelMedium
              : Theme.of(context).textTheme.titleSmall,
      overflow: TextOverflow.ellipsis,
      maxLines: maxlines,
      textAlign: textAlign,
    );
  }
}
