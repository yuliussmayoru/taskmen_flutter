import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:taskmen/core/error/model/error.dart';
import 'package:taskmen/core/utils/use_case.dart';
import 'package:taskmen/features/create_assignment/domain/entities/customer_entity.dart';
import 'package:taskmen/features/create_assignment/domain/usecase/get_customers_usecase.dart';

part 'get_customer_state.dart';

class GetCustomerCubit extends Cubit<GetCustomerState> {
  GetCustomerCubit({required this.useCase}) : super(GetCustomerInitial());

  final GetCustomersUseCase useCase;

  void getCustomer() async {
    emit(GetCustomerLoading());
    final result = await useCase(NoParams());
    result?.fold(
        (l) => emit(GetCustomerFailed(error: ErrorModel(message: l.messsage))),
        (r) => emit(GetCustomerSuccess(data: r.data)));
  }
}
