part of 'get_current_position_cubit.dart';

abstract class GetCurrentPositionState extends Equatable {
  const GetCurrentPositionState();

  @override
  List<Object> get props => [];
}

class GetCurrentPositionInitial extends GetCurrentPositionState {}

class GetCurrentPositionLoading extends GetCurrentPositionState {}

class GetCurrentPositionFailed extends GetCurrentPositionState {
  final ErrorModel error;

  const GetCurrentPositionFailed({required this.error});
}

class GetCurrentPositionSuccess extends GetCurrentPositionState {
  final Location data;

  const GetCurrentPositionSuccess({required this.data});
}

class GetCurrentPositionIsMocked extends GetCurrentPositionState {
  final String message;

  const GetCurrentPositionIsMocked({required this.message});
}
