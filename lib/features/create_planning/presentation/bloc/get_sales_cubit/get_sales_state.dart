part of 'get_sales_cubit.dart';

sealed class GetSalesState extends Equatable {
  const GetSalesState();

  @override
  List<Object> get props => [];
}

final class GetSalesInitial extends GetSalesState {}

final class GetSalesLoading extends GetSalesState {}

final class GetSalesSuccess extends GetSalesState {
  final List<SalesDatumEntity> data;

  const GetSalesSuccess({required this.data});
}

final class GetSalesFailed extends GetSalesState {
  final ErrorModel error;

  const GetSalesFailed({required this.error});
}
