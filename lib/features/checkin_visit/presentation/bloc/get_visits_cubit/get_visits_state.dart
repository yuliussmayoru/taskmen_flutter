part of 'get_visits_cubit.dart';

sealed class GetVisitsState extends Equatable {
  const GetVisitsState();

  @override
  List<Object> get props => [];
}

final class GetVisitsInitial extends GetVisitsState {}

final class GetVisitsLoading extends GetVisitsState {}

final class GetVisitsSuccess extends GetVisitsState {
  final List<VisitDatumEntity> data;

  const GetVisitsSuccess({required this.data});
}

final class GetVisitsFailed extends GetVisitsState {
  final ErrorModel error;

  const GetVisitsFailed({required this.error});
}
