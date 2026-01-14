import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:taskmen/core/error/model/error.dart';
import 'package:taskmen/features/planning/domain/usecase/create_planning_usecase.dart';

part 'create_planning_state.dart';

class CreatePlanningCubit extends Cubit<CreatePlanningState> {
  CreatePlanningCubit({required this.useCase}) : super(CreatePlanningInitial());

  final CreatePlanningUseCase useCase;

  void createPlanning({required PlanningParams params}) async {
    emit(CreatePlanningLoading());
    final result = await useCase(params);
    result?.fold(
        (l) =>
            emit(CreatePlanningFailed(error: ErrorModel(message: l.messsage))),
        (r) => emit((CreatePlanningSuccess(message: r.message))));
  }
}
