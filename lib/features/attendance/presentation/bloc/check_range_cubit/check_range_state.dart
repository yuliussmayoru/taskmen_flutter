part of 'check_range_cubit.dart';

sealed class CheckRangeState extends Equatable {
  const CheckRangeState();

  @override
  List<Object> get props => [];
}

final class CheckRangeInitial extends CheckRangeState {}

final class CheckRangeLoading extends CheckRangeState {}

final class CheckRangeSuccess extends CheckRangeState {
  final RangeEntityDatum data;

  const CheckRangeSuccess({required this.data});
}

final class CheckRangeFailed extends CheckRangeState {
  final ErrorModel error;

  const CheckRangeFailed({required this.error});
}
