import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:taskmen/app/widgets/custom_text_widget.dart';

class ClockWidget extends StatelessWidget {
  const ClockWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder(
      stream: Stream.periodic(const Duration(seconds: 1)),
      builder: (context, snapshot) {
        return CustomTextWidget(
          text: DateFormat('HH:mm:ss').format(DateTime.now()),
          size: 32,
          weight: FontWeight.w600,
        );
      },
    );
  }
}
