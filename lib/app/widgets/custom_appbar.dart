import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../themes/color.dart';
import 'custom_text_widget.dart';

AppBar customAppBar(
    {required String title,
    List<Widget>? actionIcons,
    bool? automaticallyImplyLeading}) {
  return AppBar(
    elevation: 0,
    scrolledUnderElevation: 0,
    centerTitle: true,
    flexibleSpace: FlexibleSpaceBar(
      background: Container(
        decoration: BoxDecoration(
            color: kWhite,
            borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(10.r),
                bottomRight: Radius.circular(10.r))),
      ),
    ),
    actions: actionIcons,
    automaticallyImplyLeading: automaticallyImplyLeading ?? true,
    shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
            bottomLeft: Radius.circular(10.r),
            bottomRight: Radius.circular(10.r))),
    title: CustomTextWidget(
      text: title,
      size: 18,
      weight: FontWeight.w600,
    ),
  );
}
