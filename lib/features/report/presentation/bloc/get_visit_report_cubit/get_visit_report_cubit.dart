import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:taskmen/core/error/model/error.dart';
import 'package:taskmen/features/checkin_visit/domain/entities/visit_entity.dart';
import 'package:taskmen/features/checkin_visit/domain/usecase/get_visits_usecase.dart';

part 'get_visit_report_state.dart';

class GetVisitReportCubit extends Cubit<GetVisitReportState> {
  GetVisitReportCubit({required this.useCase}) : super(GetVisitReportInitial());

  final GetVisitsUseCase useCase;

  void getVisitReport({required DateTimeRange params}) async {
    emit(GetVisitReportLoading());
    final result = await useCase(params);
    result?.fold(
        (l) =>
            emit(GetVisitReportFailed(error: ErrorModel(message: l.messsage))),
        (r) => emit(GetVisitReportSuccess(data: r.data)));
  }
}
