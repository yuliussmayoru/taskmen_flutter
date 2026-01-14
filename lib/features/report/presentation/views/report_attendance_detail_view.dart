import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:taskmen/features/attendance/domain/entities/attendance_entity.dart';
import 'package:taskmen/features/detail_planning/presentation/widgets/text_row_widget.dart';

import '../../../../app/widgets/custom_appbar.dart';
import '../../../../app/themes/color.dart';
import '../../../../core/utils/global_definition.dart';

class ReportAttendanceDetailView extends StatelessWidget {
  final AttendanceDatumEntity data;

  const ReportAttendanceDetailView({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    return ReportAttendanceDetailPage(data: data);
  }
}

class ReportAttendanceDetailPage extends StatefulWidget {
  final AttendanceDatumEntity data;
  const ReportAttendanceDetailPage({
    super.key,
    required this.data,
  });

  @override
  State<ReportAttendanceDetailPage> createState() => _ReportAttendanceDetailPageState();
}

class _ReportAttendanceDetailPageState extends State<ReportAttendanceDetailPage> {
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
                TextRowWidget(title: 'Nama Karyawan', trailing: widget.data.user.name),
                SizedBox(
                  height: 12.h,
                ),
                TextRowWidget(title: 'Keterangan Clock In', trailing: widget.data.descriptionIn ?? '-'),
                SizedBox(
                  height: 12.h,
                ),
                TextRowWidget(title: 'Keterangan Clock Out', trailing: widget.data.descriptionOut ?? '-'),
                SizedBox(
                  height: 12.h,
                ),
                TextRowWidget(title: 'Clock In Range', trailing: widget.data.inLocation.contains('in') ? 'di dalam jangkauan' : 'di luar jangkauan'),
                SizedBox(
                  height: 12.h,
                ),
                TextRowWidget(title: 'Clock Out Range', trailing: widget.data.inLocation.contains('in') ? 'di dalam jangkauan' : 'di luar jangkauan'),
                SizedBox(
                  height: 12.h,
                ),
                TextRowWidget(title: 'Jam masuk', trailing: DateFormat('HH:mm').format(DateTime.parse(widget.data.checkIn))),
                SizedBox(
                  height: 12.h,
                ),
                TextRowWidget(title: 'Jam keluar', trailing: widget.data.checkOut == null ? '-' : DateFormat('HH:mm').format(DateTime.parse(widget.data.checkOut!))),
                SizedBox(
                  height: 12.h,
                ),
                TextRowWidget(title: 'Total jam kerja', trailing: (widget.data.clock ?? '-').toString()),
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
