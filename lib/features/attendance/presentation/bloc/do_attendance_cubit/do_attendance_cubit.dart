import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:taskmen/core/error/model/error.dart';
import 'package:taskmen/features/attendance/domain/usecase/do_attendance_usecase.dart';
import 'package:taskmen/features/login/domain/entities/common_entity.dart';

part 'do_attendance_state.dart';

class DoAttendanceCubit extends Cubit<DoAttendanceState> {
  DoAttendanceCubit({required this.useCase}) : super(DoAttendanceInitial());

  final DoAttendanceUseCase useCase;

  void clockIn({required AttendanceParams params}) async {
    emit(ClockinLoading());
    final result = await useCase(AttendanceParams(
        latitude: params.latitude,
        longitude: params.longitude,
        type: 'in',
        description: params.description,
        location: params.location));
    result?.fold(
        (l) => emit(ClockinFailed(error: ErrorModel(message: l.messsage))),
        (r) => emit(ClockinSuccess(data: r)));
  }

  void clockOut({required AttendanceParams params}) async {
    emit(ClockOutLoading());
    final result = await useCase(AttendanceParams(
        latitude: params.latitude,
        longitude: params.longitude,
        type: 'out',
        location: params.location));
    result?.fold(
        (l) => emit(ClockOutFailed(error: ErrorModel(message: l.messsage))),
        (r) => emit(ClockOutSuccess(data: r)));
  }
}
