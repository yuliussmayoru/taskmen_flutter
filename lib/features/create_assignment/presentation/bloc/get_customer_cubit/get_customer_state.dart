part of 'get_customer_cubit.dart';

sealed class GetCustomerState extends Equatable {
  const GetCustomerState();

  @override
  List<Object> get props => [];
}

final class GetCustomerInitial extends GetCustomerState {}

final class GetCustomerLoading extends GetCustomerState {}

final class GetCustomerSuccess extends GetCustomerState {
  final List<CustomerDatumEntity> data;

  const GetCustomerSuccess({required this.data});
}

final class GetCustomerFailed extends GetCustomerState {
  final ErrorModel error;

  const GetCustomerFailed({required this.error});
}
