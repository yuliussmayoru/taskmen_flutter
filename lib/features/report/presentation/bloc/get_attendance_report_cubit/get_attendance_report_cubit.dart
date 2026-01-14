import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:taskmen/core/error/model/error.dart';
import 'package:taskmen/features/attendance/domain/entities/attendance_entity.dart';
import 'package:taskmen/features/report/domain/usecase/get_attendance_report_usecase.dart';

part 'get_attendance_report_state.dart';

class GetAttendanceReportCubit extends Cubit<GetAttendanceReportState> {
  GetAttendanceReportCubit({required this.useCase})
      : super(GetAttendanceReportInitial());

  final GetAttendanceReportUseCase useCase;

  void getAttendanceReport({required DateTimeRange params}) async {
    emit(GetAttendanceReportLoading());
    final result = await useCase(params);
    result?.fold(
        (l) => emit(
            GetAttendanceReportFailed(error: ErrorModel(message: l.messsage))),
        (r) => emit(GetAttendanceReportSuccess(data: r.data)));
  }
}
