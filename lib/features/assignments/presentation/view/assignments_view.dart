import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:taskmen/app/widgets/custom_text_widget.dart';
import 'package:taskmen/app/themes/color.dart';
import 'package:taskmen/app/widgets/loading_widget.dart';
import 'package:taskmen/features/assignments/domain/usecase/get_dashboard_assignments_usecase.dart';
import 'package:taskmen/features/assignments/presentation/bloc/get_dashboard_assignments_cubit/get_dashboard_assignments_cubit.dart';
import 'package:taskmen/features/home/presentation/bloc/get_total_assignment_cubit/get_total_assignment_cubit.dart';
import 'package:taskmen/injection_container.dart';

import '../../../../core/utils/global_definition.dart';
import '../../../../core/utils/helpers.dart';
import '../widgets/assignment_tile_widget.dart';

class AssignmentsView extends StatelessWidget {
  final int id;
  const AssignmentsView({super.key, required this.id});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => sl<GetTotalAssignmentCubit>()
            ..getTotalAssignment(
              dateTimeRange: DateTimeRange(
                start: DateTime.now().subtract(const Duration(days: 6)),
                end: DateTime.now(),
              ),
            ),
        ),
        BlocProvider(
          create: (context) => sl<GetDashboardAssignmentsCubit>()
            ..getDashboardAssignments(
                params: FilterParams(
              id: id,
              dateRange: DateTimeRange(
                start: DateTime.now().subtract(const Duration(days: 6)),
                end: DateTime.now(),
              ),
            )),
        ),
      ],
      child: AssignmentsPage(id: id),
    );
  }
}

class AssignmentsPage extends StatefulWidget {
  final int id;
  const AssignmentsPage({super.key, required this.id});

  @override
  State<AssignmentsPage> createState() => _AssignmentsPageState();
}

class _AssignmentsPageState extends State<AssignmentsPage> {
  DateTimeRange _selectedDate = DateTimeRange(end: DateTime.now(), start: DateTime.now().subtract(const Duration(days: 6)));

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: appBar(),
      body: Column(
        children: [
          dateRangeBoxWidget(),
          assignmentProgressIndicatorWidget(),
          dashboardAssignmentsBuilder(),
        ],
      ),
    );
  }

  BlocBuilder<GetDashboardAssignmentsCubit, GetDashboardAssignmentsState> dashboardAssignmentsBuilder() {
    return BlocBuilder<GetDashboardAssignmentsCubit, GetDashboardAssignmentsState>(
      builder: (context, state) {
        if (state is GetDashboardAssignmentsFailed) {
          return Center(
            child: CustomTextWidget(text: state.error.message),
          );
        }
        if (state is GetDashboardAssignmentsSuccess) {
          state.data.sort((a, b) => b.createdAt.compareTo(a.createdAt));
          return Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: ListView.builder(
                  itemCount: state.data.length,
                  itemBuilder: (context, index) {
                    final data = state.data[index];
                    return Padding(
                      padding: EdgeInsets.only(top: index == 0 ? 24 : 0, bottom: 16),
                      child: AssignmentTileWidget(
                        data: data,
                      ),
                    );
                  }),
            ),
          );
        }
        return const Center(
          child: LoadingWidget(),
        );
      },
    );
  }

  Widget assignmentProgressIndicatorWidget() {
    return BlocBuilder<GetTotalAssignmentCubit, GetTotalAssignmentState>(builder: (context, state) {
      if (state is GetTotalAssignmentFailed) {
        return CustomTextWidget(text: state.error.message);
      }
      if (state is GetTotalAssignmentSuccess) {
        final data = state.data.where((element) => element.sales.id == widget.id).firstOrNull;

        return Container(
          width: double.infinity,
          padding: EdgeInsets.symmetric(vertical: 16.h, horizontal: 40.w),
          decoration: BoxDecoration(color: kWhite, borderRadius: BorderRadius.only(bottomRight: Radius.circular(10.r), bottomLeft: Radius.circular(10.r))),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              CustomTextWidget(
                text: '${data!.done}/${data.notDone}',
                size: 16,
                weight: FontWeight.w600,
              ),
              const SizedBox(
                height: 4,
              ),
              ClipRRect(
                borderRadius: kBorderRadius,
                child: LinearProgressIndicator(
                  value: data.done == 0 ? 0 : data.notDone.toDouble() / data.done.toDouble(),
                  color: kBlack,
                  backgroundColor: kLightGrey,
                  minHeight: 12.h,
                ),
              ),
              SizedBox(
                height: 8.h,
              ),
              CustomTextWidget(
                text: '${data.done} Tugas Selesai',
                color: kLightGrey,
              ),
            ],
          ),
        );
      }
      return const LoadingWidget();
    });
  }

  Container dateRangeBoxWidget() {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(vertical: 16.h),
      decoration: const BoxDecoration(gradient: kBlackGradient),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          dateTextWidget(date: _selectedDate.start),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 24.h),
            child: Icon(
              Icons.arrow_right_alt_rounded,
              color: kWhite,
              size: 30.sp,
            ),
          ),
          dateTextWidget(isEndDate: true, date: _selectedDate.end)
        ],
      ),
    );
  }

  Column dateTextWidget({bool isEndDate = false, DateTime? date}) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CustomTextWidget(
            text: isEndDate ? 'Berakhir' : 'Mulai',
            size: 12,
            color: kWhite,
          ),
          Row(
            children: [
              CustomTextWidget(
                text: DateFormat('dd').format(date!),
                size: 32,
                color: kWhite,
              ),
              SizedBox(
                width: 8.w,
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomTextWidget(
                    text: DateFormat('EEE').format(date),
                    color: kWhite,
                    size: 12,
                  ),
                  CustomTextWidget(
                    text: DateFormat('MMM').format(date),
                    color: kWhite,
                    size: 12,
                  )
                ],
              )
            ],
          )
        ],
      );

  AppBar appBar() {
    return AppBar(
      centerTitle: true,
      elevation: 0,
      title: BlocBuilder<GetDashboardAssignmentsCubit, GetDashboardAssignmentsState>(
        builder: (context, state) {
          if (state is GetTotalAssignmentSuccess) {
            final data = (state as GetTotalAssignmentSuccess).data.where((element) => element.sales.id == widget.id).firstOrNull;

            return CustomTextWidget(
              text: 'Tugas ${data?.sales.name}',
              size: 18,
              weight: FontWeight.w600,
            );
          }

          return const SizedBox.shrink();
        },
      ),
      actions: [
        Padding(
          padding: const EdgeInsets.only(right: 5.0),
          child: IconButton(
              onPressed: () async {
                final pickedDate = await selectDateRange();
                if (pickedDate != null && pickedDate != _selectedDate) {
                  setState(() {
                    _selectedDate = pickedDate;
                    context.read<GetDashboardAssignmentsCubit>().getDashboardAssignments(params: FilterParams(id: widget.id, dateRange: _selectedDate));
                    context.read<GetTotalAssignmentCubit>().getTotalAssignment(dateTimeRange: _selectedDate);
                  });
                }
              },
              icon: const Icon(Icons.calendar_today_outlined)),
        )
      ],
    );
  }
}
