part of 'get_products_cubit.dart';

sealed class GetProductsState extends Equatable {
  const GetProductsState();

  @override
  List<Object> get props => [];
}

final class GetProductsInitial extends GetProductsState {}

final class GetProductsLoading extends GetProductsState {}

final class GetProductsSuccess extends GetProductsState {
  final List<ProductDatumEntity> data;

  const GetProductsSuccess({required this.data});
}

final class GetProductsFailed extends GetProductsState {
  final ErrorModel error;

  const GetProductsFailed({required this.error});
}
