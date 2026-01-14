import 'package:flutter/material.dart';

import '../themes/color.dart';

class LoadingWidget extends StatelessWidget {
  const LoadingWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(3),
        child: CircularProgressIndicator(
          strokeAlign: -3,
          strokeWidth: 5,
          valueColor: const AlwaysStoppedAnimation<Color>(kBlack),
          backgroundColor: kBlack.withValues(alpha: 0.2),
        ),
      ),
    );
  }
}
