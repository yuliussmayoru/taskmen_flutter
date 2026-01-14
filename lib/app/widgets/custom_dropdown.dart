import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../core/utils/global_definition.dart';
import '../themes/color.dart';
import 'custom_text_widget.dart';

class CustomDropdown extends StatelessWidget {
  const CustomDropdown({
    super.key,
    this.label,
    required this.items,
    required this.onChanged,
    this.validator,
    this.hintText,
    this.isWithoutLabel = false,
    this.value,
  });

  final String? label;
  final List<DropdownMenuItem<dynamic>>? items;
  final void Function(dynamic)? onChanged;
  final String? hintText;
  final dynamic value;
  final String? Function(dynamic)? validator;
  final bool isWithoutLabel;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        isWithoutLabel
            ? const SizedBox()
            : Padding(
                padding: EdgeInsets.only(bottom: 4.h),
                child: CustomTextWidget(text: label ?? ''),
              ),
        DropdownButtonFormField(
          key: ValueKey(value),
          validator: validator,
          dropdownColor: kWhite,
          initialValue: value,
          borderRadius: kBorderRadius,
          items: items,
          onChanged: onChanged,
          hint: Text(hintText ?? ''),
          isExpanded: true,
          decoration: InputDecoration(
            contentPadding: const EdgeInsets.all(16),
            fillColor: kWhite,
            filled: true,
            focusedErrorBorder: OutlineInputBorder(
              borderRadius: kBorderRadius,
              borderSide: const BorderSide(width: 0.1, color: kSoftGrey),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: kBorderRadius,
              borderSide: const BorderSide(color: Colors.red),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: kBorderRadius,
              borderSide: const BorderSide(width: 0.1, color: kSoftGrey),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: kBorderRadius,
              borderSide: const BorderSide(width: 0.1, color: kSoftGrey),
            ),
          ),
          icon: const Icon(Icons.keyboard_arrow_down_rounded, color: kBlack),
        ),
      ],
    );
  }
}
