import 'package:flutter_neumorphic_plus/flutter_neumorphic.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:taskmen/app/themes/color.dart';
import 'package:taskmen/app/widgets/custom_text_widget.dart';

import '../../core/utils/global_definition.dart';

class TextFieldWithLabel extends StatelessWidget {
  const TextFieldWithLabel({
    super.key,
    this.hintText,
    this.controller,
    this.validator,
    this.isReadOnly = false,
    this.onTap,
    this.prefixIcon,
    this.suffixIcon,
    this.keyboardType,
    this.maxLines,
    this.label,
    this.isDisabled = false,
    this.isWithOutLabel = false,
    this.obscureText,
  });

  final String? hintText;
  final TextEditingController? controller;
  final String? Function(String?)? validator;
  final bool isReadOnly;
  final void Function()? onTap;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final TextInputType? keyboardType;
  final int? maxLines;
  final bool? obscureText;
  final String? label;
  final bool isDisabled;
  final bool isWithOutLabel;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        isWithOutLabel ? const SizedBox() : CustomTextWidget(text: label ?? ''),
        SizedBox(height: isWithOutLabel ? 0 : 4.h),
        TextFormField(
          controller: controller,
          maxLines: maxLines,
          validator: validator,
          obscureText: obscureText ?? false,
          onTap: onTap,
          keyboardType: keyboardType,
          readOnly: isReadOnly,
          decoration: InputDecoration(
            contentPadding: EdgeInsets.symmetric(
              vertical: 10.h,
              horizontal: 16.w,
            ),
            suffixIcon: suffixIcon,
            prefixIcon: prefixIcon,
            hintText: hintText,
            fillColor: isDisabled && isReadOnly
                ? kLightGrey.withValues(alpha: 0.2)
                : kWhite,
            filled: true,
            enabledBorder: OutlineInputBorder(
              borderRadius: kBorderRadius,
              borderSide: const BorderSide(width: 0.1, color: kSoftGrey),
            ),
            border: OutlineInputBorder(
              borderRadius: kBorderRadius,
              borderSide: const BorderSide(width: 0.1, color: kSoftGrey),
            ),
          ),
        ),
      ],
    );
  }
}
