import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:taskmen/core/error/model/error.dart';
import 'package:taskmen/core/utils/use_case.dart';
import 'package:taskmen/features/assignments/domain/entities/assignment_entity.dart';
import 'package:taskmen/features/assignments/domain/usecase/get_assignment_by_id_usecase.dart';

part 'get_assignment_by_id_state.dart';

class GetAssignmentByIdCubit extends Cubit<GetAssignmentByIdState> {
  GetAssignmentByIdCubit({required this.useCase})
      : super(GetAssignmentByIdInitial());

  final GetAssignmentByIdUseCase useCase;

  void getAssignmentById({required int id}) async {
    emit(GetAssignmentByIdLoading());
    final result = await useCase(IdParams(id: id));
    result?.fold(
        (l) => emit(
            GetAssignmentByIdFailed(error: ErrorModel(message: l.messsage))),
        (r) => emit(GetAssignmentByIdSuccess(data: r.data)));
  }
}
