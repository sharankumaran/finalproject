import 'package:finalproject/common/widgets/round_container/Round_container.dart';
import 'package:finalproject/common/widgets/text_editors/heading_text.dart';
import 'package:finalproject/utilities/constants/size.dart';
import 'package:flutter/material.dart';

class BillingAmountSection extends StatelessWidget {
  const BillingAmountSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TsectionTEXTheading(
          title: 'Payment Methods',

          buttontitle: 'Change',
          onPressed: () {},
        ),
        SizedBox(height: TSizes.spaceBottomItems / 2),
        Row(
          children: [
            TRoundContainer(
              radius: 3,
              bordercolor: Colors.transparent,
              width: 60,
              height: 70,
              backgroundcolor: Colors.transparent,
              padding: EdgeInsets.all(TSizes.sm),
              child: Image(
                image: AssetImage('assets/products/paypal.png'),
                fit: BoxFit.contain,
              ),
            ),
            SizedBox(width: TSizes.spaceBottomItems / 2),
            Text('Pay Pal,', style: Theme.of(context).textTheme.bodyLarge),
          ],
        ),
      ],
    );
  }
}
