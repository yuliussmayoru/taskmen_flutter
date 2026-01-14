import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:taskmen/core/error/model/error.dart';
import 'package:taskmen/core/utils/use_case.dart';
import 'package:taskmen/features/create_planning/domain/entity/sales_entity.dart';
import 'package:taskmen/features/create_planning/domain/usecase/get_sales_usecase.dart';

part 'get_sales_state.dart';

class GetSalesCubit extends Cubit<GetSalesState> {
  GetSalesCubit({required this.useCase}) : super(GetSalesInitial());

  final GetSalesUseCase useCase;

  void getSales() async {
    emit(GetSalesLoading());
    final result = await useCase(NoParams());
    result?.fold(
        (l) => emit(GetSalesFailed(error: ErrorModel(message: l.messsage))),
        (r) => emit(GetSalesSuccess(data: r.data)));
  }
}
