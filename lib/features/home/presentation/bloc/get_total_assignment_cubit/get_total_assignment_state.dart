part of 'get_total_assignment_cubit.dart';

sealed class GetTotalAssignmentState extends Equatable {
  const GetTotalAssignmentState();

  @override
  List<Object> get props => [];
}

final class GetTotalAssignmentInitial extends GetTotalAssignmentState {}

final class GetTotalAssignmentLoading extends GetTotalAssignmentState {}

final class GetTotalAssignmentFailed extends GetTotalAssignmentState {
  final ErrorModel error;

  const GetTotalAssignmentFailed({required this.error});
}

final class GetTotalAssignmentSuccess extends GetTotalAssignmentState {
  final List<TotalAssignmentDatumEntity> data;

  const GetTotalAssignmentSuccess({required this.data});
}
