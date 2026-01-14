part of 'do_visit_cubit.dart';

sealed class DoVisitState extends Equatable {
  const DoVisitState();

  @override
  List<Object> get props => [];
}

final class DoVisitInitial extends DoVisitState {}

final class CheckInLoading extends DoVisitState {}

final class CheckInSuccess extends DoVisitState {
  final VisitDatumEntity? data;

  const CheckInSuccess({required this.data});
}

final class CheckInFailed extends DoVisitState {
  final ErrorModel error;

  const CheckInFailed({required this.error});
}

final class CheckOutLoading extends DoVisitState {}

final class CheckOutSuccess extends DoVisitState {
  final VisitDatumEntity? data;

  const CheckOutSuccess({required this.data});
}

final class CheckOutFailed extends DoVisitState {
  final ErrorModel error;

  const CheckOutFailed({required this.error});
}
