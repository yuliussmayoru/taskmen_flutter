import 'package:flutter_neumorphic_plus/flutter_neumorphic.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:taskmen/core/utils/global_definition.dart';

import '../themes/color.dart';

class CustomTextField extends StatelessWidget {
  const CustomTextField(
      {super.key,
      this.hintText,
      this.controller,
      this.validator,
      this.isReadOnly = false,
      this.onTap,
      this.prefixIcon,
      this.suffixIcon,
      this.keyboardType,
      this.maxLines,
      this.obscureText});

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

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      validator: validator,
      keyboardType: isReadOnly ? TextInputType.none : keyboardType,
      maxLines: maxLines ?? 1,
      onTap: onTap,
      style: const TextStyle(fontSize: 20),
      obscureText: obscureText ?? false,
      decoration: InputDecoration(
        fillColor: kWhite,
        filled: true,
        contentPadding: EdgeInsets.symmetric(vertical: 10.h, horizontal: 16.w),
        suffixIcon: suffixIcon,
        prefixIcon: prefixIcon,
        hintText: hintText,
        enabledBorder: OutlineInputBorder(
          borderRadius: kBorderRadius,
          borderSide: const BorderSide(
            width: 0.1,
            color: kSoftGrey,
          ),
        ),
        border: OutlineInputBorder(
          borderRadius: kBorderRadius,
          borderSide: const BorderSide(
            width: 0.1,
            color: kSoftGrey,
          ),
        ),
      ),
    );
  }
}
