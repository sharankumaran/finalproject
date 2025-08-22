import 'package:flutter/material.dart';

class ProductPriceText extends StatelessWidget {
  const ProductPriceText({
    super.key,
    this.currencySIGN = '\$',
    this.islarge = false,
    this.linethrough = false,
    this.maxlines = 1,
    required this.price,
  });

  final String currencySIGN, price;
  final int maxlines;
  final bool islarge;
  final bool linethrough;

  @override
  Widget build(BuildContext context) {
    return Text(
      currencySIGN + price,
      maxLines: maxlines,
      overflow: TextOverflow.ellipsis,
      style:
          islarge
              ? Theme.of(context).textTheme.headlineMedium!.apply(
                decoration: linethrough ? TextDecoration.lineThrough : null,
              )
              : Theme.of(context).textTheme.titleMedium!.apply(
                decoration: linethrough ? TextDecoration.lineThrough : null,
              ),
    );
  }
}
