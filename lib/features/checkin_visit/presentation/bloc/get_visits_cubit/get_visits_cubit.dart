import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_neumorphic_plus/flutter_neumorphic.dart';
import 'package:taskmen/core/error/model/error.dart';
import 'package:taskmen/features/checkin_visit/domain/entities/visit_entity.dart';
import 'package:taskmen/features/checkin_visit/domain/usecase/get_visits_usecase.dart';

part 'get_visits_state.dart';

class GetVisitsCubit extends Cubit<GetVisitsState> {
  GetVisitsCubit({required this.useCase}) : super(GetVisitsInitial());

  final GetVisitsUseCase useCase;

  void getVisits({required DateTimeRange filterParams}) async {
    emit(GetVisitsLoading());
    final result = await useCase(filterParams);
    result?.fold(
        (l) => emit(GetVisitsFailed(error: ErrorModel(message: l.messsage))),
        (r) => emit(GetVisitsSuccess(data: r.data)));
  }
}
