import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:taskmen/core/error/model/error.dart';
import 'package:taskmen/features/assignments/domain/entities/assignment_entity.dart';
import 'package:taskmen/features/assignments/domain/usecase/get_dashboard_assignments_usecase.dart';

part 'get_dashboard_assignments_state.dart';

class GetDashboardAssignmentsCubit extends Cubit<GetDashboardAssignmentsState> {
  GetDashboardAssignmentsCubit({required this.useCase})
      : super(GetDashboardAssignmentsInitial());

  final GetDashboardAssignmentsUseCase useCase;

  void getDashboardAssignments({required FilterParams params}) async {
    emit(GetDashboardAssignmentsLoading());
    final result = await useCase(params);
    result?.fold(
        (l) => emit(GetDashboardAssignmentsFailed(
            error: ErrorModel(message: l.messsage))),
        (r) => emit(GetDashboardAssignmentsSuccess(data: r.data)));
  }
}
