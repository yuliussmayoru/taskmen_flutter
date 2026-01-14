import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:taskmen/core/error/model/error.dart';
import 'package:taskmen/features/planning/domain/entity/planning_entity.dart';
import 'package:taskmen/features/planning/domain/usecase/get_plannings_usecase.dart';

part 'get_plannings_state.dart';

class GetPlanningsCubit extends Cubit<GetPlanningsState> {
  GetPlanningsCubit({required this.useCase}) : super(GetPlanningsInitial());

  final GetPlanningsUseCase useCase;

  void getPlannings({String? name}) async {
    emit(GetPlanningsLoading());
    final result = await useCase(SearchParams(name: name));
    result?.fold(
        (l) => emit(GetPlanningsFailed(error: ErrorModel(message: l.messsage))),
        (r) => emit(GetPlanningsSuccess(data: r.data)));
  }
}
