part of 'get_type_assignment_cubit.dart';

sealed class GetTypeAssignmentState extends Equatable {
  const GetTypeAssignmentState();

  @override
  List<Object> get props => [];
}

final class GetTypeAssignmentInitial extends GetTypeAssignmentState {}

final class GetTypeAssignmentLoading extends GetTypeAssignmentState {}

final class GetTypeAssignmentSuccess extends GetTypeAssignmentState {
  final List<TypeAssignmentDatumEntity> data;

  const GetTypeAssignmentSuccess({required this.data});
}

final class GetTypeAssignmentFailed extends GetTypeAssignmentState {
  final ErrorModel error;

  const GetTypeAssignmentFailed({required this.error});
}
