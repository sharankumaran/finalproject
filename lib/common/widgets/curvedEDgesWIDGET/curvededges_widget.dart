import 'package:finalproject/common/widgets/curveEDGES/curve_edges.dart';
import 'package:flutter/material.dart';

class TCurveEdgesWidget extends StatelessWidget {
  const TCurveEdgesWidget({super.key, this.child});
  final Widget? child;
  @override
  Widget build(BuildContext context) {
    return ClipPath(clipper: TCurvedEdges(), child: child);
  }
}
