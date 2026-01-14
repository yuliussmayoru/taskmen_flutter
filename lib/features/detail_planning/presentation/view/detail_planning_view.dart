import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:taskmen/app/widgets/custom_appbar.dart';
import 'package:taskmen/app/widgets/custom_text_widget.dart';
import 'package:taskmen/app/themes/color.dart';
import 'package:taskmen/app/widgets/loading_widget.dart';
import 'package:taskmen/core/utils/animated_route.dart';
import 'package:taskmen/core/utils/use_case.dart';

import 'package:taskmen/features/create_assignment/presentation/view/create_assignment_view.dart';
import 'package:taskmen/features/detail_visit/presentation/views/detail_visit_view.dart';
import 'package:taskmen/features/planning/domain/entity/planning_entity.dart';
import 'package:taskmen/features/planning/presentation/widgets/planning_box_widget.dart';
import 'package:taskmen/injection_container.dart';

import '../../../../core/utils/global_definition.dart';
import '../../../assignments/presentation/bloc/get_assignment_cubit/get_assignments_cubit.dart';
import '../widgets/text_row_widget.dart';

class DetailPlanningView extends StatelessWidget {
  final PlanningDatumEntity data;
  const DetailPlanningView({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) =>
              sl<GetAssignmentsCubit>()
                ..getAssignments(params: IdParams(id: data.id)),
        ),
      ],
      child: DetailPlanningPage(data: data),
    );
  }
}

class DetailPlanningPage extends StatelessWidget {
  final PlanningDatumEntity data;
  const DetailPlanningPage({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppBar(title: 'Detail Planning'),
      floatingActionButton: fabWidget(context),
      body: CustomScrollView(
        slivers: [detailPlanningBox(), sliverAppbar(), assignmentsBuilder()],
      ),
    );
  }

  Widget assignmentsBuilder() {
    return BlocBuilder<GetAssignmentsCubit, GetAssignmentsState>(
      builder: (context, state) {
        if (state is GetAssignmentsSuccess) {
          return state.data.isEmpty
              ? const SliverToBoxAdapter(child: Center(child: Text('NO DATA')))
              : SliverList(
                  delegate: SliverChildBuilderDelegate(
                    (context, index) => Padding(
                      padding: EdgeInsets.symmetric(horizontal: 24.w),
                      child: PlanningBoxWidget(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => DetailVisitView(
                                isFromAssignment: true,
                                id: state.data[index].id,
                              ),
                            ),
                          );
                        },
                        title: state.data[index].task,
                        subTitle: state.data[index].description,
                        dateTrailing: state.data[index].createdAt,
                        sales: state.data[index].sales?.name ?? '',
                      ),
                    ),
                    childCount: state.data.length,
                  ),
                );
        }
        return const SliverToBoxAdapter(child: LoadingWidget());
      },
    );
  }

  Widget fabWidget(BuildContext context) {
    return FloatingActionButton(
      onPressed: () async {
        await Navigator.push(
          context,
          animateRoute(child: CreateAssignmentView(planningId: data.id)),
        );
        if (context.mounted) {
          context.read<GetAssignmentsCubit>().getAssignments(
            params: IdParams(id: data.id),
          );
        }
      },
      child: const Icon(Icons.add),
    );
  }

  SliverAppBar sliverAppbar() {
    return SliverAppBar(
      elevation: 0,
      centerTitle: false,
      automaticallyImplyLeading: false,
      backgroundColor: kBackgroundColor,
      scrolledUnderElevation: 0,
      flexibleSpace: FlexibleSpaceBar(
        background: Container(color: kBackgroundColor),
      ),
      floating: true,
      pinned: true,
      title: Padding(
        padding: EdgeInsets.only(left: 10.w),
        child: Column(
          children: [
            SizedBox(height: 16.h),
            const CustomTextWidget(
              text: 'Penugasan',
              size: 16,
              weight: FontWeight.w500,
            ),
            SizedBox(height: 16.h),
          ],
        ),
      ),
    );
  }

  SliverToBoxAdapter detailPlanningBox() {
    return SliverToBoxAdapter(
      child: Column(
        children: [
          Container(
            margin: const EdgeInsets.all(24),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              borderRadius: kBorderRadius,
              color: kWhite,
            ),
            child: Column(
              children: [
                TextRowWidget(title: 'Sales', trailing: data.assignTo.name),
                const SizedBox(height: 8),
                TextRowWidget(title: 'Judul Planning', trailing: data.name),
              ],
            ),
          ),
          Divider(color: Colors.grey.shade400),
        ],
      ),
    );
  }
}
