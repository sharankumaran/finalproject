import 'package:finalproject/utilities/constants/colors.dart';
import 'package:finalproject/utilities/device/device_utility.dart';
import 'package:flutter/material.dart';

class TTab_Bar extends StatelessWidget implements PreferredSizeWidget {
  const TTab_Bar({super.key, required this.tabs});
  final List<Widget> tabs;
  @override
  Widget build(BuildContext context) {
    return Material(
      child: TabBar(
        tabAlignment: TabAlignment.center,
        isScrollable: true,
        indicatorColor: TColors.primary,
        unselectedLabelColor: TColors.black,
        labelColor: TColors.black,
        tabs: tabs,
      ),
    );
  }

  @override
  // TODO: implement preferredSize
  Size get preferredSize => Size.fromHeight(TDeviceUtility.getAppBarHeight());
}
