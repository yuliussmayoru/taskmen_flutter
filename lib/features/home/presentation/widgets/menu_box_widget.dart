import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../app/widgets/custom_text_widget.dart';
import '../../../../app/themes/color.dart';
import '../../../../core/utils/global_definition.dart';

class MenuBoxWIdget extends StatelessWidget {
  const MenuBoxWIdget({
    super.key,
    required this.page,
    required this.svgUrl,
    required this.title,
  });

  final String svgUrl;
  final String title;
  final Widget page;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        GestureDetector(
          onTap: () {
            Navigator.push(context, MaterialPageRoute(builder: (_) => page));
          },
          child: Container(
            padding: const EdgeInsets.all(15),
            margin: EdgeInsets.only(bottom: 16.h),
            width: 64.w,
            height: 64.h,
            decoration: BoxDecoration(
              borderRadius: kBorderRadius,
              color: kWhite,
              boxShadow: [kBoxShadow],
            ),
            child: SvgPicture.asset(
              svgUrl,
            ),
          ),
        ),
        CustomTextWidget(
          text: title,
          size: 16,
          weight: FontWeight.w500,
        ),
      ],
    );
  }
}
