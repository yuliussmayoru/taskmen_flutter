import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:taskmen/features/assignments/domain/entities/assignment_entity.dart';
import 'package:taskmen/features/assignments/presentation/widgets/badge_chip_widget.dart';

import '../../../../app/widgets/custom_text_widget.dart';
import '../../../../app/themes/color.dart';
import '../../../../core/utils/global_definition.dart';

class AssignmentTileWidget extends StatelessWidget {
  final AssignmentDatumEntity? data;
  const AssignmentTileWidget({super.key, this.data});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 5.h),
      shape: kRoundedBorder,
      tileColor: kWhite,
      title: CustomTextWidget(
        text: data?.task ?? '-',
        size: 16,
        weight: FontWeight.w500,
      ),
      subtitle: CustomTextWidget(
        text: data?.description ?? '-',
      ),
      trailing: BadgeChipWidget(
        text: data?.status,
      ),
    );
  }
}
