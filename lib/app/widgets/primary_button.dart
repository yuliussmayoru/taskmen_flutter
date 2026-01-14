import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:taskmen/app/widgets/custom_text_widget.dart';

import '../../core/utils/global_definition.dart';
import '../themes/color.dart';

class PrimaryButton extends StatelessWidget {
  const PrimaryButton(
      {super.key,
      required this.onPressed,
      required this.title,
      this.isDisable = false,
      this.isLoading = false});

  final void Function()? onPressed;
  final String title;
  final bool isLoading;
  final bool isDisable;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: isDisable ? null : onPressed,
        style: ElevatedButton.styleFrom(
            padding: EdgeInsets.symmetric(vertical: 10.h),
            shape: kRoundedBorder,
            backgroundColor: kBlack),
        child: isLoading
            ? const CircularProgressIndicator(
                strokeWidth: 5,
                strokeAlign: -3,
                valueColor: AlwaysStoppedAnimation<Color>(kWhite),
              )
            : CustomTextWidget(
                text: title,
                size: 20,
                color: isDisable ? kSoftGrey : kWhite,
                weight: FontWeight.w600,
              ),
      ),
    );
  }
}
