import 'package:flutter/material.dart';

import '../../app/themes/color.dart';

final navigatorKey = GlobalKey<NavigatorState>();
final scaffoldMessengerKey = GlobalKey<ScaffoldMessengerState>();
final kBorderRadius = BorderRadius.circular(10);
final kRoundedBorder = RoundedRectangleBorder(borderRadius: kBorderRadius);
final kBoxShadow = BoxShadow(
  color: kBlack.withValues(alpha: 0.1),
  offset: const Offset(0, 2),
  blurRadius: 4,
  spreadRadius: 0,
);
const kBlackGradient = LinearGradient(
  begin: Alignment.centerLeft,
  end: Alignment.centerRight,
  colors: [Color(0xff303030), Color(0xff1e1e1e)],
);
