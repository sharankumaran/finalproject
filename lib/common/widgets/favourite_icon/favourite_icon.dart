import 'package:flutter/material.dart';

class TFAVOURITEicon extends StatelessWidget {
  const TFAVOURITEicon({
    super.key,
    this.width,
    this.height,
    this.size,
    this.onpressed,
    this.backgroundcolor,
    this.color,
    required this.icon,
  });

  final double? width, height, size;
  final IconData icon;
  final Color? color;
  final Color? backgroundcolor;
  final VoidCallback? onpressed;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(100),
        color: Colors.white,
      ),
      child: IconButton(
        onPressed: onpressed,
        icon: Icon(icon, color: Colors.red),
      ),
    );
  }
}
