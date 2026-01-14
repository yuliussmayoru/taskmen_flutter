import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:taskmen/app/widgets/custom_text_widget.dart';
import 'package:taskmen/app/themes/color.dart';

import '../../../../core/utils/global_definition.dart';

class BadgeChipWidget extends StatelessWidget {
  const BadgeChipWidget(
      {super.key, this.isFailed = false, this.isProgress = false, this.text});
  final bool isProgress;
  final bool isFailed;
  final String? text;
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 4.h, horizontal: 8.w),
      decoration: BoxDecoration(
          borderRadius: kBorderRadius,
          color: isProgress
              ? kSemanticLightOrange
              : isFailed
                  ? kPink
                  : kSemanticLightGreen),
      child: CustomTextWidget(
        size: 12,
        weight: FontWeight.w600,
        text: text!,
        color: isProgress
            ? kSemanticOrange
            : isFailed
                ? kSemanticRed
                : kSemanticGreen,
      ),
    );
  }
}
