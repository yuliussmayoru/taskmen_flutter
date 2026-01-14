import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../app/widgets/custom_text_widget.dart';
import '../../../../core/utils/global_definition.dart';

class ExpandedTileWidget extends StatelessWidget {
  const ExpandedTileWidget({
    super.key,
    this.isExpanded = false,
    this.onTap,
    required this.title,
    this.customer,
    required this.clockIn,
    required this.clockOut,
  });

  final bool isExpanded;
  final void Function()? onTap;
  final String title;
  final String? customer;
  final String clockIn;
  final String clockOut;

  @override
  Widget build(BuildContext context) {
    return AnimatedSize(
      duration: const Duration(milliseconds: 400),
      curve: Curves.easeIn,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(16),
          margin: EdgeInsets.symmetric(horizontal: 24.w),
          decoration: BoxDecoration(borderRadius: kBorderRadius, color: Colors.white, boxShadow: [kBoxShadow]),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  CustomTextWidget(
                    text: title,
                    size: 16,
                    weight: FontWeight.w500,
                  ),
                  if(customer != null)
                  CustomTextWidget(
                    text: customer ?? '',
                    size: 16,
                    weight: FontWeight.w500,
                  ),
                ],
              ),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 14.0),
                child: Divider(
                  color: Colors.black,
                  height: 1,
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  CustomTextWidget(
                    text: 'Clock in',
                    size: 16,
                    weight: FontWeight.w500,
                  ),
                  CustomTextWidget(
                    text: clockIn,
                    size: 16,
                    weight: FontWeight.w500,
                  ),
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  CustomTextWidget(
                    text: 'Clock out',
                    size: 16,
                    weight: FontWeight.w500,
                  ),
                  CustomTextWidget(
                    text: clockIn,
                    size: 16,
                    weight: FontWeight.w500,
                  ),
                ],
              ),
              // isExpanded ? content : const SizedBox()
            ],
          ),
        ),
      ),
    );
  }
}
