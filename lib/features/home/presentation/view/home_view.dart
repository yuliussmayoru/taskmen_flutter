import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_neumorphic_plus/flutter_neumorphic.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:taskmen/app/widgets/custom_text_widget.dart';
import 'package:taskmen/app/themes/color.dart';
import 'package:taskmen/app/widgets/loading_widget.dart';
import 'package:taskmen/core/utils/helpers.dart';
import 'package:taskmen/features/assignments/domain/entities/total_assignment_entity.dart';
import 'package:taskmen/features/attendance/presentation/view/attendance_view.dart';
import 'package:taskmen/features/home/domain/entities/product_focus_entity.dart';
import 'package:taskmen/features/home/presentation/bloc/get_product_focus_cubit/get_product_focus_cubit.dart';
import 'package:taskmen/features/home/presentation/bloc/get_total_assignment_cubit/get_total_assignment_cubit.dart';
import 'package:taskmen/features/list_of_visit/presentation/view/visit_wrapper_view.dart';
import 'package:taskmen/features/planning/presentation/view/planning_view.dart';
import 'package:taskmen/features/report/presentation/views/report_tabbar_view.dart';
import 'package:taskmen/injection_container.dart';

import '../../../../core/utils/global_definition.dart';
import '../../../assignments/presentation/view/assignments_view.dart';
import '../widgets/menu_box_widget.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) =>
              sl<GetTotalAssignmentCubit>()..getTotalAssignment(
                dateTimeRange: DateTimeRange(
                  start: DateTime.now().subtract(const Duration(days: 6)),
                  end: DateTime.now(),
                ),
              ),
        ),
        BlocProvider(
          create: (context) => sl<GetProductFocusCubit>()..getProductFocus(),
        ),
      ],
      child: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: appBar(),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 24.w),
        child: ListView(
          children: [
            SizedBox(height: 20.h),
            menuRowWidget(),
            SizedBox(height: 40.h),
            productFocusBuilder(),
            SizedBox(height: 16.h),
            totalAssignmentBuilder(),
          ],
        ),
      ),
    );
  }

  Row menuRowWidget() {
    return const Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        MenuBoxWIdget(
          svgUrl: 'assets/icons/planning_icon.svg',
          title: 'Planning',
          page: PlanningView(),
        ),
        MenuBoxWIdget(
          svgUrl: 'assets/icons/visit_icon.svg',
          title: 'Kunjungan',
          page: VisitWrapperView(),
        ),
        MenuBoxWIdget(
          svgUrl: 'assets/icons/attendance_icon.svg',
          title: 'Kehadiran',
          page: AttendanceView(),
        ),
        MenuBoxWIdget(
          svgUrl: 'assets/icons/report_icon.svg',
          title: 'Laporan',
          page: ReportTabbarView(),
        ),
      ],
    );
  }

  Widget totalAssignmentBuilder() =>
      BlocBuilder<GetTotalAssignmentCubit, GetTotalAssignmentState>(
        builder: (context, state) {
          if (state is GetTotalAssignmentFailed) {
            return CustomTextWidget(text: state.error.message);
          }
          if (state is GetTotalAssignmentSuccess) {
            return assignmentBoxWidget(data: state.data);
          }
          return const LoadingWidget();
        },
      );

  Widget productFocusBuilder() =>
      BlocBuilder<GetProductFocusCubit, GetProductFocusState>(
        builder: (context, state) {
          if (state is GetProductFocusFailed) {
            return CustomTextWidget(text: state.error.message);
          }
          if (state is GetProductFocusSuccess) {
            return productFocusBoxWidget(data: state.data);
          }
          return const LoadingWidget();
        },
      );

  Widget assignmentBoxWidget({List<TotalAssignmentDatumEntity>? data}) {
    return Column(
      children: List.generate(
        data!.length,
        (index) => GestureDetector(
          onTap: () {
            Navigator.push(
              navigatorKey.currentState!.context,
              MaterialPageRoute(
                builder: (_) => AssignmentsView(id: data[index].sales.id),
              ),
            );
          },
          child: Container(
            padding: const EdgeInsets.all(16),
            margin: EdgeInsets.only(bottom: 12.h),
            decoration: BoxDecoration(
              borderRadius: kBorderRadius,
              color: kWhite,
              boxShadow: [kBoxShadow],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const CustomTextWidget(
                      text: 'Penugasan / Pelaksanaan',
                      size: 16,
                      weight: FontWeight.w500,
                      color: kSoftGrey,
                    ),
                    CustomTextWidget(
                      text: data[index].sales.name,
                      size: 16,
                      weight: FontWeight.w500,
                    ),
                  ],
                ),
                SizedBox(height: 16.h),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    CustomTextWidget(
                      text: '${data[index].done}/${data[index].notDone}',
                      size: 20,
                      weight: FontWeight.w600,
                    ),
                    SizedBox(height: 8.h),
                    Neumorphic(
                      style: const NeumorphicStyle(
                        depth: -1,
                        intensity: 8,
                        color: kWhite,
                        shadowDarkColor: Color.fromRGBO(0, 0, 0, 0.40),
                      ),
                      child: LinearProgressIndicator(
                        value: data[index].done == 0
                            ? 0
                            : data[index].notDone.toDouble() /
                                  data[index].done.toDouble(),
                        color: kBlack,
                        backgroundColor: kWhite,
                        minHeight: 12,
                      ),
                    ),
                    SizedBox(height: 8.h),
                    Align(
                      alignment: Alignment.centerRight,
                      child: CustomTextWidget(
                        text: '${data[index].done} Tugas Belum Selesai',
                        color: kLightGrey,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Container productFocusBoxWidget({List<ProductFocusDatumEntity>? data}) {
    final products = data
        ?.map((e) => e.product.name)
        .toString()
        .replaceAll(RegExp(r'[()]'), '');
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: kBorderRadius,
        color: kWhite,
        boxShadow: [kBoxShadow],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const CustomTextWidget(
            text: 'Product Focus',
            size: 16,
            color: kSoftGrey,
            weight: FontWeight.w500,
          ),
          SizedBox(height: 8.h),
          CustomTextWidget(
            weight: FontWeight.w500,
            text:
                '${DateFormat('dd / MM / yyyy').format(getDaysOfTheWeek()[0])}  -  ${DateFormat('dd / MM / yyyy').format(getDaysOfTheWeek()[6])}',
          ),
          SizedBox(height: 15.h),
          CustomTextWidget(
            text: data == null ? 'NO DATA' : products ?? '-',
            size: 20,
            weight: FontWeight.w600,
            isUsedMaxLines: false,
          ),
        ],
      ),
    );
  }

  PreferredSize appBar() {
    return PreferredSize(
      preferredSize: Size.fromHeight(96.h),
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 24.h),
        decoration: BoxDecoration(
          color: kWhite,
          borderRadius: BorderRadius.only(
            bottomLeft: Radius.circular(10.r),
            bottomRight: Radius.circular(10.r),
          ),
        ),
        child: SafeArea(
          child: Row(
            children: [
              Container(
                width: 48.w,
                height: 48.h,
                decoration: BoxDecoration(
                  borderRadius: kBorderRadius,
                  color: Colors.grey.withValues(alpha: 0.3),
                ),
                child: const Center(child: Icon(Icons.person)),
              ),
              SizedBox(width: 16.w),
              const CustomTextWidget(
                text: 'Selamat Datang',
                size: 20,
                weight: FontWeight.w500,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
