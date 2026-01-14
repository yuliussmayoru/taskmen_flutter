part of 'get_assignments_cubit.dart';

sealed class GetAssignmentsState extends Equatable {
  const GetAssignmentsState();

  @override
  List<Object> get props => [];
}

final class GetAssignmentsInitial extends GetAssignmentsState {}

final class GetAssignmentsLoading extends GetAssignmentsState {}

final class GetAssignmentsSuccess extends GetAssignmentsState {
  final List<AssignmentDatumEntity> data;

  const GetAssignmentsSuccess({required this.data});
}

final class GetAssignmentsFailed extends GetAssignmentsState {
  final ErrorModel error;

  const GetAssignmentsFailed({required this.error});
}
