import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_neumorphic_plus/flutter_neumorphic.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:taskmen/app/widgets/loading_widget.dart';
import 'package:taskmen/core/utils/helpers.dart';
import 'package:taskmen/features/checkin_visit/presentation/bloc/get_visits_cubit/get_visits_cubit.dart';
import 'package:taskmen/features/detail_visit/presentation/views/detail_visit_view.dart';
import 'package:taskmen/injection_container.dart';

import '../../../../app/widgets/custom_appbar.dart';
import '../../../../core/utils/animated_route.dart';
import '../../../create_assignment/presentation/view/create_assignment_view.dart';
import '../widgets/planning_box_widget.dart';

class PlanningView extends StatelessWidget {
  const PlanningView({super.key});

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
      child: const PlanningPage(),
    );
  }
}

class PlanningPage extends StatefulWidget {
  const PlanningPage({super.key});

  @override
  State<PlanningPage> createState() => _PlanningPageState();
}

class _PlanningPageState extends State<PlanningPage> {
  DateTimeRange? _selectedDate;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppBar(
        title: 'Planning',
        actionIcons: [
          Padding(
            padding: const EdgeInsets.only(right: 5.0),
            child: IconButton(
                onPressed: () async {
                  final pickedDate = await selectDateRange();
                  if (pickedDate != null && pickedDate != _selectedDate) {
                    setState(() {
                      pickedDate.end.add(const Duration(days: 1));
                      _selectedDate = pickedDate;

                      context.read<GetVisitsCubit>().getVisits(filterParams: _selectedDate!);
                    });
                  }
                },
                icon: const Icon(Icons.calendar_today_outlined)),
          )
        ],
      ),
      floatingActionButton: fabBtn(),
      body: Column(
        children: [
          SizedBox(
            height: 16.h,
          ),
          Expanded(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 24.w),
              child: BlocBuilder<GetVisitsCubit, GetVisitsState>(
                builder: (context, state) {
                  if (state is GetVisitsFailed) {
                    return Center(
                      child: Text(state.error.message),
                    );
                  }
                  if (state is GetVisitsSuccess) {
                    state.data.sort((a, b) => b.createdAt.compareTo(a.createdAt));
                    final isEmpty = state.data.isEmpty || state.data == [];
                    return isEmpty
                        ? const Center(
                            child: Text('NO DATA'),
                          )
                        : ListView.builder(
                            itemCount: state.data.length,
                            itemBuilder: (context, index) {
                              final data = state.data[index];
                              return PlanningBoxWidget(
                                title: data.assignment!.task,
                                dateTrailing: data.assignment!.expectedStartDate,
                                subTitle: data.assignment!.description,
                                sales: data.assignment!.sales?.name ?? '',
                                onTap: () => Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                        builder: (_) => DetailVisitView(
                                              id: data.id,
                                              isFromAssignment: true,
                                              withEdit: true,
                                            ))),
                              );
                            });
                  }
                  return const LoadingWidget();
                },
              ),
            ),
          )
        ],
      ),
    );
  }

  AppBar appBar() => customAppBar(title: 'Planning', actionIcons: [
        Padding(
          padding: EdgeInsets.only(right: 16.w),
          child: GestureDetector(
              onTap: () async {
                final pickedDate = await selectDateRange();
                if (pickedDate != null) {
                  setState(() {
                    _selectedDate = pickedDate;
                    context.read<GetVisitsCubit>().getVisits(filterParams: _selectedDate!);
                  });
                }
              },
              child: const Icon(Icons.calendar_today)),
        )
      ]);

  Widget fabBtn() {
    return FloatingActionButton(
      elevation: 4,
      onPressed: () async {
        await Navigator.push(context, animateRoute(child: const CreateAssignmentView()));
        if (!mounted) return;
        context.read<GetVisitsCubit>().getVisits(
              filterParams: DateTimeRange(
                start: DateTime.now(),
                end: DateTime.now(),
              ),
            );
      },
      child: const Icon(Icons.add),
    );
  }
}
