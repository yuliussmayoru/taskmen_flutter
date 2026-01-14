part of 'get_plannings_cubit.dart';

sealed class GetPlanningsState extends Equatable {
  const GetPlanningsState();

  @override
  List<Object> get props => [];
}

final class GetPlanningsInitial extends GetPlanningsState {}

final class GetPlanningsLoading extends GetPlanningsState {}

final class GetPlanningsSuccess extends GetPlanningsState {
  final List<PlanningDatumEntity> data;

  const GetPlanningsSuccess({required this.data});
}

final class GetPlanningsFailed extends GetPlanningsState {
  final ErrorModel error;

  const GetPlanningsFailed({required this.error});
}
