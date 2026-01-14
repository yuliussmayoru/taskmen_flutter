part of 'do_attendance_cubit.dart';

sealed class DoAttendanceState extends Equatable {
  const DoAttendanceState();

  @override
  List<Object> get props => [];
}

final class DoAttendanceInitial extends DoAttendanceState {}

final class ClockinLoading extends DoAttendanceState {}

final class ClockinSuccess extends DoAttendanceState {
  final CommonEntity data;

  const ClockinSuccess({required this.data});
}

final class ClockinFailed extends DoAttendanceState {
  final ErrorModel error;

  const ClockinFailed({required this.error});
}

final class ClockOutLoading extends DoAttendanceState {}

final class ClockOutSuccess extends DoAttendanceState {
  final CommonEntity data;

  const ClockOutSuccess({required this.data});
}

final class ClockOutFailed extends DoAttendanceState {
  final ErrorModel error;

  const ClockOutFailed({required this.error});
}
