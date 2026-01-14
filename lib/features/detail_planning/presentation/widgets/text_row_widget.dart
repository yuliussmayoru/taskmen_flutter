import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../app/widgets/custom_text_widget.dart';

class TextRowWidget extends StatelessWidget {
  const TextRowWidget({
    super.key,
    required this.title,
    required this.trailing,
  });

  final String? title;
  final String? trailing;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CustomTextWidget(text: title ?? ''),
        SizedBox(
          width: 16.w,
        ),
        Flexible(
          child: CustomTextWidget(
            textAlign: TextAlign.end,
            text: trailing ?? '',
            size: 16,
            weight: FontWeight.w600,
          ),
        )
      ],
    );
  }
}
