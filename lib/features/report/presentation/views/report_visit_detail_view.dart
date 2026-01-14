import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:taskmen/features/checkin_visit/domain/entities/visit_entity.dart';
import 'package:taskmen/features/detail_planning/presentation/widgets/text_row_widget.dart';

import '../../../../app/widgets/custom_appbar.dart';
import '../../../../app/themes/color.dart';
import '../../../../core/utils/global_definition.dart';

class ReportVisitDetailView extends StatelessWidget {
  final VisitDatumEntity data;

  const ReportVisitDetailView({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    return ReportVisitDetailPage(data: data);
  }
}

class ReportVisitDetailPage extends StatefulWidget {
  final VisitDatumEntity data;
  const ReportVisitDetailPage({
    super.key,
    required this.data,
  });

  @override
  State<ReportVisitDetailPage> createState() => _ReportVisitDetailPageState();
}

class _ReportVisitDetailPageState extends State<ReportVisitDetailPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppBar(
        title: 'Laporan',
        automaticallyImplyLeading: true,
      ),
      body: ListView(
        children: [
          detailVisitBuilder(),
        ],
      ),
    );
  }

  Widget detailVisitBuilder() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 24.w),
      child: Column(
        children: [
          SizedBox(
            height: 24.h,
          ),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(color: kWhite, borderRadius: kBorderRadius),
            child: Column(
              children: [
                TextRowWidget(
                    title: 'Tanggal kunjungan', trailing: widget.data.assignment?.expectedStartDate == null ? '-' : DateFormat('dd MMM yyyy').format(widget.data.assignment!.expectedStartDate)),
                SizedBox(
                  height: 12.h,
                ),
                TextRowWidget(title: 'Customer', trailing: widget.data.assignment?.customer?.name ?? '-'),
                SizedBox(
                  height: 12.h,
                ),
                TextRowWidget(title: 'Sales', trailing: widget.data.assignment?.sales?.name ?? '-'),
                SizedBox(
                  height: 12.h,
                ),
                TextRowWidget(title: 'Task', trailing: widget.data.assignment?.task ?? '-'),
                SizedBox(
                  height: 12.h,
                ),
                TextRowWidget(title: 'Deskripsi', trailing: widget.data.assignment?.description ?? '-'),
                SizedBox(
                  height: 12.h,
                ),
                TextRowWidget(title: 'Tipe', trailing: widget.data.assignment?.type ?? '-'),
                SizedBox(
                  height: 12.h,
                ),
                TextRowWidget(title: 'Jam Masuk', trailing: widget.data.dateIn == null ? '-' : DateFormat('HH:mm').format(DateTime.parse(widget.data.dateIn))),
                SizedBox(
                  height: 12.h,
                ),
                TextRowWidget(title: 'Jam keluar', trailing: widget.data.dateIn == null ? '-' : DateFormat('HH:mm').format(DateTime.parse(widget.data.dateOut))),
                SizedBox(
                  height: 12.h,
                ),
                TextRowWidget(title: 'Status', trailing: widget.data.assignment?.status ?? ''),
              ],
            ),
          ),
          SizedBox(
            height: 24.h,
          ),
        ],
      ),
    );
  }
}
