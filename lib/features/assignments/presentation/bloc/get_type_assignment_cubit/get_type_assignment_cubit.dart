import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:taskmen/core/error/model/error.dart';
import 'package:taskmen/core/utils/use_case.dart';
import 'package:taskmen/features/assignments/domain/entities/type_assignment_entity.dart';
import 'package:taskmen/features/assignments/domain/usecase/get_type_assignment_usecase.dart';

part 'get_type_assignment_state.dart';

class GetTypeAssignmentCubit extends Cubit<GetTypeAssignmentState> {
  GetTypeAssignmentCubit({required this.useCase})
      : super(GetTypeAssignmentInitial());

  final GetTypeAssignmentUseCase useCase;

  void getTypeAssignment() async {
    emit(GetTypeAssignmentLoading());
    final result = await useCase(NoParams());
    result?.fold(
        (l) => emit(
            GetTypeAssignmentFailed(error: ErrorModel(message: l.messsage))),
        (r) => emit(GetTypeAssignmentSuccess(data: r.data)));
  }
}
