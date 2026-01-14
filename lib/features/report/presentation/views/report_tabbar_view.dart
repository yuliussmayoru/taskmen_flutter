import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:taskmen/app/widgets/custom_appbar.dart';
import 'package:taskmen/core/utils/global_definition.dart';
import 'package:taskmen/features/report/presentation/views/report_attendance_view.dart';
import 'package:taskmen/features/report/presentation/views/report_visit_view.dart';

import '../../../../app/themes/color.dart';

class ReportTabbarView extends StatelessWidget {
  const ReportTabbarView({super.key});

  @override
  Widget build(BuildContext context) {
    return const ReportTabbarPage();
  }
}

class ReportTabbarPage extends StatefulWidget {
  const ReportTabbarPage({super.key});

  @override
  State<ReportTabbarPage> createState() => _ReportTabbarPageState();
}

class _ReportTabbarPageState extends State<ReportTabbarPage>
    with SingleTickerProviderStateMixin {
  TabController? _tabController;

  @override
  void initState() {
    _tabController = TabController(length: 2, vsync: this);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppBar(title: 'Laporan'),
      body: Column(children: [tabsWidgets(), tabViewWidget()]),
    );
  }

  Widget tabViewWidget() {
    return Expanded(
      child: TabBarView(
        controller: _tabController,
        children: const [ReportAttendanceView(), ReportVisitView()],
      ),
    );
  }

  Widget tabsWidgets() {
    return Container(
      margin: EdgeInsets.only(top: 24.h, left: 24.w, right: 24.w),
      decoration: BoxDecoration(borderRadius: kBorderRadius, color: kWhite),
      child: TabBar(
        dividerColor: kBackgroundColor,
        indicatorWeight: 0.0,
        overlayColor: const WidgetStatePropertyAll(Colors.transparent),
        controller: _tabController,
        labelColor: kWhite,
        labelStyle: const TextStyle(fontWeight: FontWeight.w600),
        unselectedLabelStyle: const TextStyle(fontWeight: FontWeight.w400),
        indicator: BoxDecoration(borderRadius: kBorderRadius, color: kBlack),
        unselectedLabelColor: kLightGrey,
        indicatorSize: TabBarIndicatorSize.tab,
        tabs: const [
          Tab(text: 'Absen'),
          Tab(text: 'Kunjungan'),
        ],
      ),
    );
  }
}
