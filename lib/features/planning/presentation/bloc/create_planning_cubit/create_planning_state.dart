part of 'create_planning_cubit.dart';

sealed class CreatePlanningState extends Equatable {
  const CreatePlanningState();

  @override
  List<Object> get props => [];
}

final class CreatePlanningInitial extends CreatePlanningState {}

final class CreatePlanningLoading extends CreatePlanningState {}

final class CreatePlanningSuccess extends CreatePlanningState {
  final String message;

  const CreatePlanningSuccess({required this.message});
}

final class CreatePlanningFailed extends CreatePlanningState {
  final ErrorModel error;

  const CreatePlanningFailed({required this.error});
}
