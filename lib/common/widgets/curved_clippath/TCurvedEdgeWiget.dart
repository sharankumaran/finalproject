import 'package:finalproject/common/widgets/curved_clippath/curved_clippath.dart';
import 'package:flutter/material.dart';

class TCurvedEdgeswidget extends StatelessWidget {
  const TCurvedEdgeswidget({super.key, this.child});
  final Widget? child;
  @override
  Widget build(BuildContext context) {
    return ClipPath(clipper: TCurvedclippath(), child: child);
  }
}
