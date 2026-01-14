part of 'get_assignment_by_id_cubit.dart';

sealed class GetAssignmentByIdState extends Equatable {
  const GetAssignmentByIdState();

  @override
  List<Object> get props => [];
}

final class GetAssignmentByIdInitial extends GetAssignmentByIdState {}

final class GetAssignmentByIdLoading extends GetAssignmentByIdState {}

final class GetAssignmentByIdSuccess extends GetAssignmentByIdState {
  final AssignmentDatumEntity data;

  const GetAssignmentByIdSuccess({required this.data});
}

final class GetAssignmentByIdFailed extends GetAssignmentByIdState {
  final ErrorModel error;

  const GetAssignmentByIdFailed({required this.error});
}
