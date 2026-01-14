import 'dart:async';

import 'package:flutter/material.dart';
import 'package:taskmen/core/utils/global_definition.dart';

import '../../app/themes/color.dart';

Future<DateTimeRange?> selectDateRange() {
  return showDateRangePicker(
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
              appBarTheme: Theme.of(context)
                  .appBarTheme
                  .copyWith(backgroundColor: kBackgroundColor),
              colorScheme: const ColorScheme.light(
                  onPrimary: kWhite,
                  primary: kBlack,
                  onSecondary: kWhite,
                  secondary: kWhite)),
          child: child!,
        );
      },
      saveText: 'Selesai',
      context: navigatorKey.currentState!.context,
      initialDateRange: DateTimeRange(
          start: DateTime.now().subtract(const Duration(days: 6)),
          end: DateTime.now()),
      firstDate: DateTime(2015),
      lastDate: DateTime(2101));
}

Future<DateTime?> selectDate() {
  return showDatePicker(
      context: navigatorKey.currentState!.context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2018),
      lastDate: DateTime(3000));
}

class Debouncer {
  Timer? _timer;
  void run(VoidCallback action, {required int milliseconds}) {
    if (_timer?.isActive ?? false) {
      _timer?.cancel();
    }
    _timer = Timer(Duration(milliseconds: milliseconds), action);
  }
}

List<DateTime> getDaysOfTheWeek() {
  final now = DateTime.now();
  final startOfWeek = now.subtract(Duration(days: now.weekday - 1));

  final List<DateTime> weekDates =
      List.generate(7, (index) => startOfWeek.add(Duration(days: index)));

  return weekDates;
}
