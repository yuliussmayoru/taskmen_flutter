import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../themes/color.dart';

class CustomTextWidget extends StatelessWidget {
  const CustomTextWidget({
    super.key,
    required this.text,
    this.size = 14,
    this.weight = FontWeight.w400,
    this.color = kBlack,
    this.textAlign = TextAlign.start,
    this.isUsedMaxLines = true,
    this.fontFamily = 'Inter',
    this.textDecoration = TextDecoration.none,
    this.fontStyle = FontStyle.normal,
    this.maxLines = 2,
  });

  final String text;
  final double size;
  final FontWeight weight;
  final Color color;
  final TextAlign textAlign;
  final bool isUsedMaxLines;
  final String fontFamily;
  final TextDecoration textDecoration;
  final FontStyle fontStyle;
  final int maxLines;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      maxLines: isUsedMaxLines ? maxLines : null,
      textAlign: textAlign,
      style: TextStyle(
        fontSize: size.sp,
        fontWeight: weight,
        color: color,
        fontStyle: fontStyle,
        overflow: isUsedMaxLines ? TextOverflow.ellipsis : TextOverflow.visible,
        fontFamily: fontFamily,
        decoration: textDecoration,
      ),
    );
  }
}
