part of 'check_attendance_cubit.dart';

sealed class CheckAttendanceState extends Equatable {
  const CheckAttendanceState();

  @override
  List<Object> get props => [];
}

final class CheckAttendanceInitial extends CheckAttendanceState {}

final class CheckAttendanceLoading extends CheckAttendanceState {}

final class CheckAttendanceSuccess extends CheckAttendanceState {
  final AttendanceDatumEntity? data;

  const CheckAttendanceSuccess({required this.data});
}

final class CheckAttendanceFailed extends CheckAttendanceState {
  final ErrorModel error;

  const CheckAttendanceFailed({required this.error});
}
