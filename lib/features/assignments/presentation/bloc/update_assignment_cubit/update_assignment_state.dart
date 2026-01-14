part of 'update_assignment_cubit.dart';

sealed class UpdateAssignmentState extends Equatable {
  const UpdateAssignmentState();

  @override
  List<Object> get props => [];
}

final class UpdateAssignmentInitial extends UpdateAssignmentState {}

final class UpdateAssignmentLoading extends UpdateAssignmentState {}

final class UpdateAssignmentSuccess extends UpdateAssignmentState {
  final CommonEntity data;

  const UpdateAssignmentSuccess({required this.data});
}

final class UpdateAssignmentFailed extends UpdateAssignmentState {
  final ErrorModel error;

  const UpdateAssignmentFailed({required this.error});
}
