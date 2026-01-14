part of 'create_assignment_cubit.dart';

sealed class CreateAssignmentState extends Equatable {
  const CreateAssignmentState();

  @override
  List<Object> get props => [];
}

final class CreateAssignmentInitial extends CreateAssignmentState {}

final class CreateAssignmentLoading extends CreateAssignmentState {}

final class CreateAssignmentSuccess extends CreateAssignmentState {
  final CommonEntity data;

  const CreateAssignmentSuccess({required this.data});
}

final class CreateAssignmentFailed extends CreateAssignmentState {
  final ErrorModel error;

  const CreateAssignmentFailed({required this.error});
}
