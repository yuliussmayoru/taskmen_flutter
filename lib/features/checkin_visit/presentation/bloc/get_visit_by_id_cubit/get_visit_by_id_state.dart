part of 'get_visit_by_id_cubit.dart';

sealed class GetVisitByIdState extends Equatable {
  const GetVisitByIdState();

  @override
  List<Object> get props => [];
}

final class GetVisitByIdInitial extends GetVisitByIdState {}

final class GetVisitByIdLoading extends GetVisitByIdState {}

final class GetVisitByIdSuccess extends GetVisitByIdState {
  final VisitDatumEntity? data;

  const GetVisitByIdSuccess({required this.data});
}

final class GetVisitByIdFailed extends GetVisitByIdState {
  final ErrorModel error;

  const GetVisitByIdFailed({required this.error});
}
