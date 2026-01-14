import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:taskmen/core/error/model/error.dart';
import 'package:taskmen/core/utils/use_case.dart';
import 'package:taskmen/features/attendance/domain/entities/attendance_entity.dart';
import 'package:taskmen/features/attendance/domain/usecase/check_attendance_usecase.dart';

part 'check_attendance_state.dart';

class CheckAttendanceCubit extends Cubit<CheckAttendanceState> {
  CheckAttendanceCubit({required this.useCase})
      : super(CheckAttendanceInitial());

  final CheckAttendanceUseCase useCase;

  void checkAttendance({required String type}) async {
    emit(CheckAttendanceLoading());
    final result = await useCase(IdParams(id: type));
    result?.fold(
        (l) =>
            emit(CheckAttendanceFailed(error: ErrorModel(message: l.messsage))),
        (r) => emit(CheckAttendanceSuccess(data: r.data)));
  }
}
