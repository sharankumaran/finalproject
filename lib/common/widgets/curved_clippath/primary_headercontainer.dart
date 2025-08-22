import 'package:finalproject/common/widgets/curved_clippath/TCurvedEdgeWiget.dart';
import 'package:finalproject/common/widgets/custom_shapes/circular_container.dart';
import 'package:finalproject/utilities/constants/colors.dart';
import 'package:flutter/material.dart';

class TPrimaryHeadercontainer extends StatelessWidget {
  const TPrimaryHeadercontainer({super.key, required this.child});
  final Widget child;
  @override
  Widget build(BuildContext context) {
    return TCurvedEdgeswidget(
      child: Container(
        color: TColors.primary,
        padding: EdgeInsets.all(0),
        child: SizedBox(
          height: 350,
          child: Stack(
            children: [
              //background custommmm shapessssssssssssssss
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
            ],
          ),
        ),
      ),
    );
  }
}
