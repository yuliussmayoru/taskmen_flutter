part of 'get_attendance_report_cubit.dart';

sealed class GetAttendanceReportState extends Equatable {
  const GetAttendanceReportState();

  @override
  List<Object> get props => [];
}

final class GetAttendanceReportInitial extends GetAttendanceReportState {}

final class GetAttendanceReportLoading extends GetAttendanceReportState {}

final class GetAttendanceReportFailed extends GetAttendanceReportState {
  final ErrorModel error;

  const GetAttendanceReportFailed({required this.error});
}

final class GetAttendanceReportSuccess extends GetAttendanceReportState {
  final List<AttendanceDatumEntity> data;

  const GetAttendanceReportSuccess({required this.data});
}
