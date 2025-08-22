import 'package:finalproject/common/widgets/custom_shapes/circular_container.dart';
import 'package:finalproject/utilities/helpers/helperr_functions.dart';
import 'package:flutter/material.dart';

class TCHOICE_CHIP extends StatelessWidget {
  const TCHOICE_CHIP({
    super.key,
    required this.selected,
    required this.text,
    this.onSelected,
  });
  final String text;
  final bool selected;
  final void Function(bool)? onSelected;

  @override
  Widget build(BuildContext context) {
    final iscolor = THelperfunctions.getcolor(text) != null;
    return ChoiceChip(
      label: iscolor ? SizedBox() : Text(text),
      selected: selected,
      onSelected: onSelected,
      labelStyle: TextStyle(color: selected ? Colors.blue : null),
      avatar:
          iscolor
              ? TCircularContainer(
                width: 50,
                height: 50,
                backgroundcolor: THelperfunctions.getcolor(text)!,
              )
              : null,

      shape: iscolor ? CircleBorder() : null,
      labelPadding: iscolor ? EdgeInsets.all(0) : null,
      padding: iscolor ? EdgeInsets.all(0) : null,
      backgroundColor: iscolor ? THelperfunctions.getcolor(text) : null,
    );
  }
}
