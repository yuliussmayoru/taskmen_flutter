import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class LocatingLoadingWidget extends StatelessWidget {
  const LocatingLoadingWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
        const Icon(
          Icons.place,
          size: 28,
        ),
        SizedBox(
          height: 16.h,
        ),
        const Text('Mencari lokasi anda...')
      ]),
    );
  }
}
