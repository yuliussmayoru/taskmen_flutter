import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:taskmen/app/themes/color.dart';
import 'package:taskmen/app/widgets/custom_text_widget.dart';
import 'package:taskmen/app/widgets/loading_widget.dart';
import 'package:taskmen/features/report/presentation/views/report_visit_detail_view.dart';
import 'package:taskmen/injection_container.dart';

import '../../../../core/utils/global_definition.dart';
import '../../../../core/utils/helpers.dart';
import '../bloc/get_visit_report_cubit/get_visit_report_cubit.dart';
import '../widgets/expansion_tile_widget.dart';

class ReportVisitView extends StatelessWidget {
  const ReportVisitView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<GetVisitReportCubit>()..getVisitReport(params: DateTimeRange(start: DateTime.now().subtract(const Duration(days: 6)), end: DateTime.now())),
      child: const ReportVisitPage(),
    );
  }
}

class ReportVisitPage extends StatefulWidget {
  const ReportVisitPage({super.key});

  @override
  State<ReportVisitPage> createState() => _ReportVisitPageState();
}

class _ReportVisitPageState extends State<ReportVisitPage> {
  List<bool> isExpanded = [];
  DateTimeRange _selectedDateRange = DateTimeRange(start: DateTime.now().subtract(const Duration(days: 6)), end: DateTime.now());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(children: [dateRangeFilterWidget(), reportVisitConsumer()]),
    );
  }

  GestureDetector dateRangeFilterWidget() {
    return GestureDetector(
        onTap: () async {
          final pickedDate = await selectDateRange();
          if (pickedDate != null && pickedDate != _selectedDateRange) {
            setState(() {
              _selectedDateRange = pickedDate;
              context.read<GetVisitReportCubit>().getVisitReport(
                      params: DateTimeRange(
                    start: _selectedDateRange.start,
                    end: _selectedDateRange.end,
                  ));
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

  Widget reportVisitConsumer() {
    return BlocConsumer<GetVisitReportCubit, GetVisitReportState>(
      listener: (context, state) {
        if (state is GetVisitReportSuccess) {
          setState(() {
            isExpanded = List.filled(state.data.length, false);
          });
        }
      },
      builder: (context, state) {
        if (state is GetVisitReportFailed) {
          return Center(
            child: CustomTextWidget(text: state.error.message),
          );
        }
        if (state is GetVisitReportSuccess) {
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
                            title: data.assignment?.sales?.name ?? '',
                            customer: data.assignment?.customer?.name ?? '',
                            clockOut: data.dateOut == null ? '-' : DateFormat('HH:mm').format(data.dateOut),
                            clockIn: data.dateIn == null ? '-' : DateFormat('HH:mm').format(data.dateIn),
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => ReportVisitDetailView(data: data),
                                ),
                              );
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
