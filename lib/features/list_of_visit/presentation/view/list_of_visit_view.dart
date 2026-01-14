import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:taskmen/app/widgets/custom_appbar.dart';
import 'package:taskmen/app/widgets/loading_widget.dart';
import 'package:taskmen/features/checkin_visit/presentation/bloc/get_visits_cubit/get_visits_cubit.dart';
import 'package:taskmen/features/detail_visit/presentation/views/detail_visit_view.dart';
import 'package:taskmen/features/planning/presentation/widgets/planning_box_widget.dart';
import 'package:taskmen/injection_container.dart';

class ListOfVisitView extends StatelessWidget {
  const ListOfVisitView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<GetVisitsCubit>()
        ..getVisits(
          filterParams: DateTimeRange(
            start: DateTime.now(),
            end: DateTime.now(),
          ),
        ),
      child: const ListOfVisitPage(),
    );
  }
}

class ListOfVisitPage extends StatelessWidget {
  const ListOfVisitPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppBar(title: 'Kunjungan'),
      body: getVisitBuilder(),
    );
  }

  BlocBuilder<GetVisitsCubit, GetVisitsState> getVisitBuilder() {
    return BlocBuilder<GetVisitsCubit, GetVisitsState>(
      builder: (context, state) {
        switch (state) {
          case GetVisitsSuccess():
            {
              state.data.sort((a, b) => b.createdAt.compareTo(a.createdAt));
              return state.data.isEmpty
                  ? const Center(
                      child: Text('NO DATA'),
                    )
                  : ListView.builder(
                      itemCount: state.data.length,
                      itemBuilder: (context, index) {
                        return Padding(
                          padding: EdgeInsets.only(top: index == 0 ? 24.h : 0, left: 24.w, right: 24.w),
                          child: PlanningBoxWidget(
                            title: state.data[index].assignment!.task,
                            subTitle: state.data[index].assignment!.description,
                            dateTrailing: state.data[index].assignment!.expectedStartDate,
                            sales: state.data[index].assignment?.sales?.name ?? '',
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => DetailVisitView(
                                    id: state.data[index].id,
                                  ),
                                ),
                              );
                            },
                          ),
                        );
                      });
            }
          case GetVisitsFailed():
            {
              return Center(
                child: Text(state.error.message),
              );
            }
          default:
            GetVisitsInitial();
        }
        return const LoadingWidget();
      },
    );
  }
}
