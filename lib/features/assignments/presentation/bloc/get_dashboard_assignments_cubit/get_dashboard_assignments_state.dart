part of 'get_dashboard_assignments_cubit.dart';

sealed class GetDashboardAssignmentsState extends Equatable {
  const GetDashboardAssignmentsState();

  @override
  List<Object> get props => [];
}

final class GetDashboardAssignmentsInitial
    extends GetDashboardAssignmentsState {}

final class GetDashboardAssignmentsLoading
    extends GetDashboardAssignmentsState {}

final class GetDashboardAssignmentsSuccess
    extends GetDashboardAssignmentsState {
  final List<AssignmentDatumEntity> data;

  const GetDashboardAssignmentsSuccess({required this.data});
}

final class GetDashboardAssignmentsFailed extends GetDashboardAssignmentsState {
  final ErrorModel error;

  const GetDashboardAssignmentsFailed({required this.error});
}
