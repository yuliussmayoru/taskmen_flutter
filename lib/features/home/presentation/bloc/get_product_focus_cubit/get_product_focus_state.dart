part of 'get_product_focus_cubit.dart';

sealed class GetProductFocusState extends Equatable {
  const GetProductFocusState();

  @override
  List<Object> get props => [];
}

final class GetProductFocusInitial extends GetProductFocusState {}

final class GetProductFocusLoading extends GetProductFocusState {}

final class GetProductFocusFailed extends GetProductFocusState {
  final ErrorModel error;

  const GetProductFocusFailed({required this.error});
}

final class GetProductFocusSuccess extends GetProductFocusState {
  final List<ProductFocusDatumEntity> data;

  const GetProductFocusSuccess({required this.data});
}
