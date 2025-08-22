import 'package:finalproject/common/widgets/text_editors/heading_text.dart';
import 'package:finalproject/utilities/constants/size.dart';
import 'package:flutter/material.dart';

class BillingAddressSection extends StatelessWidget {
  const BillingAddressSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TsectionTEXTheading(
          title: 'Shipping Address',
          buttontitle: 'Change',
          onPressed: () {},
        ),
        Text('Saran Kumaran', style: Theme.of(context).textTheme.bodyLarge),
        Row(
          children: [
            Icon(Icons.phone, color: Colors.grey, size: 15),
            SizedBox(width: TSizes.spaceBottomItems / 2),
            Text(
              '+91+8300608413',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ],
        ),
        SizedBox(height: TSizes.spaceBottomItems / 2),
        Row(
          children: [
            Icon(Icons.location_history, color: Colors.grey, size: 17),
            SizedBox(width: TSizes.spaceBottomItems),
            Expanded(
              child: Text(
                '8h David illam shenbagavana street',
                style: Theme.of(context).textTheme.bodySmall,
                softWrap: true,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
