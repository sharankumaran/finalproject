import 'package:finalproject/utilities/constants/size.dart';
import 'package:flutter/material.dart';

class TGRIDLayoutProducts extends StatelessWidget {
  const TGRIDLayoutProducts({
    super.key,
    required this.itemcount,
    required this.itemBuilder,
    this.mainaxisExtent = 290,
  });
  final int itemcount;
  final Widget? Function(BuildContext, int) itemBuilder;
  final double? mainaxisExtent;
  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      itemCount: itemcount,
      shrinkWrap: true,
      padding: EdgeInsets.zero,
      physics: NeverScrollableScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: TSizes.gridviewSpacing,
        crossAxisSpacing: TSizes.gridviewSpacing,
        mainAxisExtent: mainaxisExtent,
      ),
      itemBuilder: itemBuilder,
    );
  }
}
