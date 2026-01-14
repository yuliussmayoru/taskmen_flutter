part of 'get_visit_report_cubit.dart';

sealed class GetVisitReportState extends Equatable {
  const GetVisitReportState();

  @override
  List<Object> get props => [];
}

final class GetVisitReportInitial extends GetVisitReportState {}

final class GetVisitReportLoading extends GetVisitReportState {}

final class GetVisitReportFailed extends GetVisitReportState {
  final ErrorModel error;

  const GetVisitReportFailed({required this.error});
}

final class GetVisitReportSuccess extends GetVisitReportState {
  final List<VisitDatumEntity> data;

  const GetVisitReportSuccess({required this.data});
}
