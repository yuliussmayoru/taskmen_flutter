import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:taskmen/core/error/model/error.dart';
import 'package:taskmen/core/utils/use_case.dart';
import 'package:taskmen/features/assignments/domain/entities/assignment_entity.dart';
import 'package:taskmen/features/assignments/domain/usecase/get_assignments_usecase.dart';

part 'get_assignments_state.dart';

class GetAssignmentsCubit extends Cubit<GetAssignmentsState> {
  GetAssignmentsCubit({required this.useCase}) : super(GetAssignmentsInitial());

  final GetAssignmentsUseCase useCase;

  void getAssignments({required IdParams params}) async {
    emit(GetAssignmentsLoading());
    final result = await useCase(params);
    result?.fold(
        (l) =>
            emit(GetAssignmentsFailed(error: ErrorModel(message: l.messsage))),
        (r) => emit(GetAssignmentsSuccess(data: r.data)));
  }
}
