import 'package:finalproject/common/widgets/curvedEDgesWIDGET/curvededges_widget.dart';
import 'package:finalproject/common/widgets/custom_shapes/circular_container.dart';
import 'package:finalproject/utilities/constants/colors.dart';
import 'package:flutter/material.dart';

class TPrimaryHeaderContainer extends StatelessWidget {
  const TPrimaryHeaderContainer({super.key, required this.child});
  final Widget child;
  @override
  Widget build(BuildContext context) {
    return TCurveEdgesWidget(
      child: Container(
        color: TColors.primary,
        padding: EdgeInsets.all(0),
        child: Stack(
          children: [
            // background custom shapessssssssssssssssssss

            //
            Positioned(
              top: -150,
              right: 250,
              child: TCircularContainer(
                backgroundcolor: TColors.textwhite.withOpacity(0.1),
              ),
            ),
            Positioned(
              top: 100,
              right: -300,
              child: TCircularContainer(
                backgroundcolor: TColors.textwhite.withOpacity(0.1),
              ),
            ),
            child,
          ],
        ),
      ),
    );
  }
}
