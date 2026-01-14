import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:taskmen/app/widgets/custom_text_widget.dart';

import '../../../../app/themes/color.dart';

class NavItem extends StatelessWidget {
  final bool isActive;
  final String activeIcon;
  final String inactiveIcon;
  final String label;
  final VoidCallback setActive;

  const NavItem({
    super.key,
    required this.isActive,
    required this.activeIcon,
    required this.inactiveIcon,
    required this.label,
    required this.setActive,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: setActive,
      child: Padding(
        padding: EdgeInsets.only(bottom: 5.h),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SvgPicture.asset(isActive ? activeIcon : inactiveIcon),
            SizedBox(height: 8.h),
            CustomTextWidget(
              text: label,
              color: isActive ? kBlack : Colors.grey,
              weight: isActive ? FontWeight.w700 : FontWeight.w400,
            ),
          ],
        ),
      ),
    );
  }
}
