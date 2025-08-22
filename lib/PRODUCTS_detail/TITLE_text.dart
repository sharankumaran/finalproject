import 'package:flutter/material.dart';

class product_title_text extends StatelessWidget {
  const product_title_text({
    super.key,
    required this.title,
    this.maxlines = 2,
    this.smallsize = false,
    this.textAlign = TextAlign.left,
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
              ? Theme.of(context).textTheme.labelLarge
              : Theme.of(context).textTheme.titleSmall,
      overflow: TextOverflow.ellipsis,
      maxLines: maxlines,
      textAlign: textAlign,
    );
  }
}
