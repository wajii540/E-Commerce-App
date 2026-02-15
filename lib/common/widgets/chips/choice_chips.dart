import 'package:e_commerce_app/common/custom%20shapes/circular_container.dart';
import 'package:e_commerce_app/utils/constants/colors.dart';
import 'package:e_commerce_app/utils/helpers/helper_function.dart';
import 'package:flutter/material.dart';

class WCoiceChip extends StatelessWidget {
  const WCoiceChip({
    super.key,
    required this.text,
    required this.onselected,
    required this.selected,
  });

  final String text;
  final Function(bool?) onselected;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    bool isColor = WHelperFunction.getColor(text) != null;
    return ChoiceChip(
      label: isColor ? SizedBox() : Text(text),
      selected: selected,
      onSelected: onselected,
      labelStyle: TextStyle(color: selected ? WColors.white : null),
      shape: isColor ? CircleBorder() : null,
      padding: isColor ? EdgeInsets.zero : null,
      backgroundColor: isColor ? WHelperFunction.getColor(text) : null,
      avatar:
          isColor
              ? WCircularContainer(
                width: 50,
                height: 50,
                backgroundcolor: WHelperFunction.getColor(text)!,
              )
              : null,
      labelPadding: isColor ? EdgeInsets.zero : null,
    );
  }
}
