import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:taskmen/app/themes/color.dart';
import 'package:taskmen/app/widgets/custom_text_widget.dart';
import 'package:taskmen/app/widgets/loading_widget.dart';
import 'package:taskmen/core/utils/global_definition.dart';
import 'package:taskmen/features/report/presentation/bloc/get_attendance_report_cubit/get_attendance_report_cubit.dart';
import 'package:taskmen/features/report/presentation/views/report_attendance_detail_view.dart';
import 'package:taskmen/injection_container.dart';

import '../../../../core/utils/helpers.dart';
import '../widgets/expansion_tile_widget.dart';

class ReportAttendanceView extends StatelessWidget {
  const ReportAttendanceView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<GetAttendanceReportCubit>()..getAttendanceReport(params: DateTimeRange(start: DateTime.now().subtract(const Duration(days: 6)), end: DateTime.now())),
      child: const ReportAttendancePage(),
    );
  }
}

class ReportAttendancePage extends StatefulWidget {
  const ReportAttendancePage({super.key});

  @override
  State<ReportAttendancePage> createState() => _ReportAttendancePageState();
}

class _ReportAttendancePageState extends State<ReportAttendancePage> {
  List<bool> isExpanded = [];
  DateTimeRange _selectedDateRange = DateTimeRange(start: DateTime.now().subtract(const Duration(days: 6)), end: DateTime.now());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(children: [dateRangeFilterWidget(), reportAttendanceConsumer()]),
    );
  }

  GestureDetector dateRangeFilterWidget() {
    return GestureDetector(
        onTap: () async {
          final pickedDate = await selectDateRange();
          if (pickedDate != null && pickedDate != _selectedDateRange) {
            setState(() {
              _selectedDateRange = pickedDate;
              context.read<GetAttendanceReportCubit>().getAttendanceReport(params: DateTimeRange(start: _selectedDateRange.start, end: _selectedDateRange.end));
            });
          }
        },
        child: Container(
          margin: EdgeInsets.only(top: 12.h, bottom: 24.h, left: 24.w, right: 24.w),
          padding: EdgeInsets.symmetric(vertical: 8.h, horizontal: 16.w),
          decoration: BoxDecoration(
              color: kWhite,
              borderRadius: kBorderRadius,
              border: Border.all(
                width: 0.1,
                color: kSoftGrey,
              )),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              CustomTextWidget(
                text: '${DateFormat('dd/MM/yyyy').format(_selectedDateRange.start)} - ${DateFormat('dd/MM/yyyy').format(_selectedDateRange.end)}',
                size: 18,
                weight: FontWeight.w500,
              ),
              const Icon(
                Icons.calendar_today_outlined,
                color: kSoftGrey,
              ),
            ],
          ),
        ));
  }

  Widget reportAttendanceConsumer() {
    return BlocConsumer<GetAttendanceReportCubit, GetAttendanceReportState>(
      listener: (context, state) {
        if (state is GetAttendanceReportSuccess) {
          setState(() {
            isExpanded = List.generate(state.data.length, (index) => false).toList();
          });
        }
      },
      builder: (context, state) {
        if (state is GetAttendanceReportFailed) {
          return Center(
            child: CustomTextWidget(text: state.error.message),
          );
        }
        if (state is GetAttendanceReportSuccess) {
          state.data.sort((a, b) => b.createdAt.compareTo(a.createdAt));
          return state.data.isEmpty
              ? const Center(
                  child: Text('NO DATA'),
                )
              : Expanded(
                  child: ListView.builder(
                      itemCount: state.data.length,
                      itemBuilder: (context, index) {
                        final data = state.data[index];
                        return Padding(
                          padding: EdgeInsets.only(bottom: 16.h),
                          child: ExpandedTileWidget(
                            isExpanded: isExpanded[index],
                            title: data.user.name,
                            clockOut: data.checkOut == null ? '-' : DateFormat('HH:mm').format(DateTime.parse(data.checkOut!)),
                            clockIn: DateFormat('HH:mm').format(DateTime.parse(data.checkIn)),
                            onTap: () {
                              Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => ReportAttendanceDetailPage(data: data),
                                  ));
                            },
                          ),
                        );
                      }),
                );
        }
        return const Center(child: LoadingWidget());
      },
    );
  }
}
