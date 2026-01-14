part of 'get_check_in_range_cubit.dart';

sealed class GetCheckInRangeState extends Equatable {
  const GetCheckInRangeState();

  @override
  List<Object> get props => [];
}

final class GetCheckInRangeInitial extends GetCheckInRangeState {}

final class GetCheckInRangeLoading extends GetCheckInRangeState {}

final class GetCheckInRangeFailed extends GetCheckInRangeState {
  final ErrorModel error;

  const GetCheckInRangeFailed({required this.error});
}

final class GetCheckInRangeSuccess extends GetCheckInRangeState {
  final CheckVisitDatumEntity? data;

  const GetCheckInRangeSuccess({required this.data});
}
