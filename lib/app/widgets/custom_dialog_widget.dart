import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:taskmen/app/widgets/loading_widget.dart';

import '../../core/utils/global_definition.dart';
import '../themes/color.dart';
import 'custom_text_widget.dart';

class LoadingDialog extends StatelessWidget {
  final String? message;
  const LoadingDialog({super.key, this.message});

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      child: AlertDialog(
        backgroundColor: kWhite,
        contentPadding: EdgeInsets.zero,
        insetPadding: EdgeInsets.symmetric(horizontal: 150.w),
        shape: kRoundedBorder,
        content: SizedBox(height: 90.h, child: const LoadingWidget()),
      ),
    );
  }
}

class ErrorDialog extends StatelessWidget {
  const ErrorDialog({
    super.key,
    required this.message,
    this.statusCode,
    this.onBack,
    this.isDismissable = true,
  });

  final String message;
  final String? statusCode;
  final bool isDismissable;
  final void Function()? onBack;

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: isDismissable,
      child: AlertDialog(
        backgroundColor: kWhite,
        shape: kRoundedBorder,
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Icon(Icons.error_outline, size: 40.sp, color: Colors.red),
            SizedBox(height: 24.h),
            CustomTextWidget(
              text: message,
              size: 18,
              weight: FontWeight.w600,
              isUsedMaxLines: false,
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 40.h),
            SizedBox(
              width: 155,
              child: ElevatedButton(
                onPressed: onBack ?? () => Navigator.pop(context),
                style: ElevatedButton.styleFrom(
                  backgroundColor: kBlack,
                  padding: EdgeInsets.symmetric(vertical: 13.h),
                  shape: RoundedRectangleBorder(borderRadius: kBorderRadius),
                ),
                child: const CustomTextWidget(
                  text: 'Kembali',
                  color: kWhite,
                  size: 20,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class SuccessDialog extends StatelessWidget {
  const SuccessDialog({
    super.key,
    required this.message,
    required this.onPressed,
  });

  final String message;
  final void Function()? onPressed;

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      child: AlertDialog(
        backgroundColor: kWhite,
        shape: kRoundedBorder,
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const Icon(Icons.check_circle_outline, size: 40),
            const SizedBox(height: 24),
            CustomTextWidget(
              text: message,
              size: 18,
              weight: FontWeight.w600,
              isUsedMaxLines: false,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 40),
            SizedBox(
              width: 155,
              child: ElevatedButton(
                onPressed: onPressed,
                style: ElevatedButton.styleFrom(
                  backgroundColor: kBlack,
                  padding: const EdgeInsets.symmetric(vertical: 13),
                  shape: RoundedRectangleBorder(borderRadius: kBorderRadius),
                ),
                child: const CustomTextWidget(
                  text: 'OK',
                  color: kWhite,
                  size: 20,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ConfirmDialog extends StatelessWidget {
  const ConfirmDialog({
    super.key,
    required this.message,
    required this.onTapConfirm,
    required this.titleConfirmBtn,
  });

  final String message;
  final void Function()? onTapConfirm;
  final String titleConfirmBtn;

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      child: AlertDialog(
        backgroundColor: kWhite,
        shape: kRoundedBorder,
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const Icon(Icons.info_outline, color: Colors.orange, size: 40),
            const SizedBox(height: 24),
            CustomTextWidget(
              text: message,
              size: 18,
              weight: FontWeight.w600,
              isUsedMaxLines: false,
              textAlign: TextAlign.center,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const CustomTextWidget(text: 'Batal', size: 14),
          ),
          ElevatedButton(
            onPressed: onTapConfirm,
            style: ElevatedButton.styleFrom(
              backgroundColor: kBlack,
              shape: kRoundedBorder,
            ),
            child: CustomTextWidget(
              text: titleConfirmBtn,
              size: 14,
              color: kWhite,
            ),
          ),
        ],
      ),
    );
  }
}
