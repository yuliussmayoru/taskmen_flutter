part of 'create_visit_cubit.dart';

sealed class CreateVisitState extends Equatable {
  const CreateVisitState();

  @override
  List<Object> get props => [];
}

final class CreateVisitInitial extends CreateVisitState {}

final class CreateVisitLoading extends CreateVisitState {}

final class CreateVisitSuccess extends CreateVisitState {
  final CommonEntity data;

  const CreateVisitSuccess({required this.data});
}

final class CreateVisitFailed extends CreateVisitState {
  final ErrorModel error;

  const CreateVisitFailed({required this.error});
}
