import 'package:finalproject/utilities/constants/colors.dart';
import 'package:flutter/material.dart';

class SettingsListtile extends StatelessWidget {
  const SettingsListtile({
    super.key,
    required this.icon,
    required this.subtitle,
    required this.title,
    this.trailing,
    this.ontap,
  });
  final IconData icon;
  final String title, subtitle;
  final Widget? trailing;
  final VoidCallback? ontap;
  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon, size: 25, color: TColors.primary),
      title: Text(title, style: Theme.of(context).textTheme.titleMedium),
      subtitle: Text(subtitle, style: Theme.of(context).textTheme.labelMedium),
      trailing: trailing,
      onTap: ontap,
    );
  }
}
