import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:taskmen/app/widgets/custom_text_widget.dart';
import 'package:taskmen/app/themes/color.dart';

import '../../../../core/utils/global_definition.dart';

class PlanningBoxWidget extends StatelessWidget {
  const PlanningBoxWidget({
    super.key,
    required this.onTap,
    required this.title,
    required this.subTitle,
    required this.sales,
    required this.dateTrailing,
  });
  final String title;
  final String subTitle;
  final String sales;
  final DateTime dateTrailing;
  final void Function()? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        margin: EdgeInsets.only(bottom: 16.h),
        decoration: BoxDecoration(color: kWhite, borderRadius: kBorderRadius),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomTextWidget(
                  text: title,
                  size: 16,
                  weight: FontWeight.w500,
                ),
                const Icon(Icons.arrow_forward_ios_rounded)
              ],
            ),
            SizedBox(
              height: 12.h,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Flexible(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomTextWidget(
                        text: subTitle,
                        size: 12,
                        weight: FontWeight.w500,
                      ),
                      SizedBox(
                        height: 8.h,
                      ),
                      CustomTextWidget(
                        text: sales,
                        size: 12,
                        color: kSoftGrey,
                        weight: FontWeight.w500,
                      ),
                    ],
                  ),
                ),
                CustomTextWidget(
                  text: DateFormat(
                    'dd MMM yyyy',
                  ).format(dateTrailing.toLocal()),
                  size: 12,
                  color: kLightGrey,
                )
              ],
            )
          ],
        ),
      ),
    );
  }
}
