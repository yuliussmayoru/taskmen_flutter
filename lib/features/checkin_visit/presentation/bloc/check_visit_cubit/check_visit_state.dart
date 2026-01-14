part of 'check_visit_cubit.dart';

sealed class CheckVisitState extends Equatable {
  const CheckVisitState();

  @override
  List<Object> get props => [];
}

final class CheckVisitInitial extends CheckVisitState {}

final class CheckVisitLoading extends CheckVisitState {}

final class CheckVisitSuccess extends CheckVisitState {
  final CheckVisitDatumEntity? data;

  const CheckVisitSuccess({required this.data});
}

final class CheckVisitFailed extends CheckVisitState {
  final ErrorModel error;

  const CheckVisitFailed({required this.error});
}
