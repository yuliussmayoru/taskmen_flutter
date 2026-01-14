import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:taskmen/core/error/model/error.dart';
import 'package:taskmen/core/utils/use_case.dart';
import 'package:taskmen/features/checkin_visit/domain/usecase/get_visit_by_id_usecase.dart';

import '../../../domain/entities/visit_entity.dart';

part 'get_visit_by_id_state.dart';

class GetVisitByIdCubit extends Cubit<GetVisitByIdState> {
  GetVisitByIdCubit({required this.useCase}) : super(GetVisitByIdInitial());

  final GetVisitByIdUseCase useCase;

  void getVisitById({required int id}) async {
    emit(GetVisitByIdLoading());
    final result = await useCase(IdParams(id: id));
    result?.fold(
        (l) => emit(GetVisitByIdFailed(
            error: ErrorModel(error: l.toString(), message: l.messsage))),
        (r) => emit(GetVisitByIdSuccess(data: r.data)));
  }
}
