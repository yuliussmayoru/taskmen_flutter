import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:taskmen/core/error/model/error.dart';
import 'package:taskmen/features/assignments/domain/usecase/create_assignment_usecase.dart';
import 'package:taskmen/features/login/domain/entities/common_entity.dart';

part 'create_assignment_state.dart';

class CreateAssignmentCubit extends Cubit<CreateAssignmentState> {
  CreateAssignmentCubit({required this.useCase})
      : super(CreateAssignmentInitial());

  final CreateAssignmentUseCase useCase;

  void createAssignment({required AssignmentParams params}) async {
    emit(CreateAssignmentLoading());
    final result = await useCase(params);
    result?.fold(
        (l) => emit(
            CreateAssignmentFailed(error: ErrorModel(message: l.messsage))),
        (r) => emit(CreateAssignmentSuccess(data: r)));
  }
}
