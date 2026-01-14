import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:taskmen/core/error/model/error.dart';
import 'package:taskmen/features/checkin_visit/domain/usecase/create_visit_usecase.dart';
import 'package:taskmen/features/login/domain/entities/common_entity.dart';

part 'create_visit_state.dart';

class CreateVisitCubit extends Cubit<CreateVisitState> {
  CreateVisitCubit({required this.useCase}) : super(CreateVisitInitial());

  final CreateVisitUseCase useCase;

  void createVisit({required int id, bool? checkSupervisor}) async {
    emit(CreateVisitLoading());
    final result = await useCase(
        CreateVisitParams(id: id, checkSupervisor: checkSupervisor));
    result?.fold(
        (l) => emit(CreateVisitFailed(error: ErrorModel(message: l.messsage))),
        (r) => emit(CreateVisitSuccess(data: r)));
  }
}
