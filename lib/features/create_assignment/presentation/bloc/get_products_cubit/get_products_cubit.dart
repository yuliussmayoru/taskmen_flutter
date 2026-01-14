import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:taskmen/core/error/model/error.dart';
import 'package:taskmen/core/utils/use_case.dart';
import 'package:taskmen/features/create_assignment/domain/entities/products_entity.dart';
import 'package:taskmen/features/create_assignment/domain/usecase/get_products_usecase.dart';

part 'get_products_state.dart';

class GetProductsCubit extends Cubit<GetProductsState> {
  GetProductsCubit({required this.useCase}) : super(GetProductsInitial());

  final GetProductsUseCase useCase;

  void getProducts() async {
    emit(GetProductsLoading());
    final result = await useCase(NoParams());
    result?.fold(
        (l) => emit(GetProductsFailed(error: ErrorModel(message: l.messsage))),
        (r) => emit(GetProductsSuccess(data: r.data)));
  }
}
