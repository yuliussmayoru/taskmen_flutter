import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:taskmen/core/error/model/error.dart';
import 'package:taskmen/features/assignments/domain/usecase/create_assignment_usecase.dart';
import 'package:taskmen/features/assignments/domain/usecase/update_assignment_usecase.dart';
import 'package:taskmen/features/login/domain/entities/common_entity.dart';

part 'update_assignment_state.dart';

class UpdateAssignmentCubit extends Cubit<UpdateAssignmentState> {
  UpdateAssignmentCubit({required this.useCase})
      : super(UpdateAssignmentInitial());

  final UpdateAssignmentUseCase useCase;

  void updateAssignment({required AssignmentParams params}) async {
    emit(UpdateAssignmentLoading());
    final result = await useCase(params);
    result?.fold(
        (l) => emit(
            UpdateAssignmentFailed(error: ErrorModel(message: l.messsage))),
        (r) => emit(UpdateAssignmentSuccess(data: r)));
  }
}
