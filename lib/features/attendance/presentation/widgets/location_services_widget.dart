import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../app/widgets/custom_action_chip.dart';
import '../../../../app/widgets/custom_text_widget.dart';

class LocationServicesWidget extends StatelessWidget {
  const LocationServicesWidget({
    super.key,
    required this.label,
    required this.onPressed,
    required this.btnLabel,
  });

  final String label;
  final void Function()? onPressed;
  final String btnLabel;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(top: 100.h, left: 24.w, right: 24.w),
      child: Center(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            CustomTextWidget(
              text: label,
              size: 16,
              weight: FontWeight.w500,
              isUsedMaxLines: false,
              textAlign: TextAlign.center,
            ),
            SizedBox(
              height: 8.h,
            ),
            CustomActionChip(
              label: btnLabel,
              onPressed: onPressed,
            )
          ],
        ),
      ),
    );
  }
}
