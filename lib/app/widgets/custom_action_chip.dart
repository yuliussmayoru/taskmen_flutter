import 'package:flutter/material.dart';

import '../themes/color.dart';
import 'custom_text_widget.dart';

class CustomActionChip extends StatelessWidget {
  const CustomActionChip(
      {super.key, required this.label, required this.onPressed});

  final String label;
  final void Function()? onPressed;

  @override
  Widget build(BuildContext context) {
    return ActionChip(
        backgroundColor: kBlack,
        onPressed: onPressed,
        label: CustomTextWidget(
          text: label,
          color: kWhite,
        ));
  }
}
