import 'package:finalproject/utilities/constants/size.dart';
import 'package:flutter/material.dart';

class BillingPaymentSection extends StatelessWidget {
  const BillingPaymentSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        //------subtotal-----
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('Sub-Total', style: Theme.of(context).textTheme.bodyMedium),
            Text('\$250.0', style: Theme.of(context).textTheme.bodyMedium),
          ],
        ),
        SizedBox(height: TSizes.spaceBottomItems / 2),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('Shipping-fee', style: Theme.of(context).textTheme.bodyMedium),
            Text('\$25.0', style: Theme.of(context).textTheme.labelMedium),
          ],
        ),
        SizedBox(height: TSizes.spaceBottomItems / 2),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('Tax-Fee', style: Theme.of(context).textTheme.bodyMedium),
            Text('\$2.0', style: Theme.of(context).textTheme.labelMedium),
          ],
        ),
        SizedBox(height: TSizes.spaceBottomItems / 2),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('Order Total', style: Theme.of(context).textTheme.bodyMedium),
            Text('\$350.0', style: Theme.of(context).textTheme.titleMedium),
          ],
        ),
      ],
    );
  }
}
