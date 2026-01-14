import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:taskmen/core/utils/global_definition.dart';
import 'package:taskmen/features/attendance/domain/entities/attendance_entity.dart';

import '../../../../app/themes/color.dart';
import '../../../../app/widgets/custom_text_widget.dart';

class AttendanceDoneWidget extends StatelessWidget {
  final AttendanceDatumEntity data;
  const AttendanceDoneWidget({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(top: 24.h, left: 24.w, right: 24.w),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(24),
            decoration:
                BoxDecoration(color: kWhite, borderRadius: kBorderRadius),
            child: recordedAttendanceWidget(
                place: data.inLocation,
                companyName: data.user.company?.name,
                time: data.createdAt),
          ),
          SizedBox(
            height: 24.h,
          ),
          Container(
            padding: const EdgeInsets.all(24),
            decoration:
                BoxDecoration(color: kWhite, borderRadius: kBorderRadius),
            child: recordedAttendanceWidget(
                place: data.outLocation,
                title: 'Clock-Out',
                companyName: data.user.company?.name,
                time: data.updatedAt),
          )
        ],
      ),
    );
  }

  Column recordedAttendanceWidget(
      {String? title, DateTime? time, String? companyName, String? place}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            CustomTextWidget(
              text: title ?? 'Clock-In',
              size: 20,
              weight: FontWeight.w600,
            ),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                color: place == 'office' ? kSemanticLightGreen : kPink,
              ),
              child: CustomTextWidget(
                text:
                    place == 'office' ? 'Dalam Jangkauan' : 'Diluar Jangkauan',
                size: 12,
                weight: FontWeight.w600,
                color: place != 'office' ? kSemanticRed : kSemanticGreen,
              ),
            )
          ],
        ),
        CustomTextWidget(
          text: 'Recorded ${DateFormat('HH:mm').format(time!.toLocal())}',
          size: 20,
          weight: FontWeight.w600,
        ),
        SizedBox(
          height: 8.h,
        ),
        CustomTextWidget(
          text: companyName ?? '',
          size: 16,
        ),
      ],
    );
  }
}
