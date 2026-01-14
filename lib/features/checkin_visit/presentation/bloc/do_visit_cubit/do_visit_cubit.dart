import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:taskmen/core/error/model/error.dart';
import 'package:taskmen/features/checkin_visit/domain/entities/visit_entity.dart';
import 'package:taskmen/features/checkin_visit/domain/usecase/check_in_usecase.dart';

part 'do_visit_state.dart';

class DoVisitCubit extends Cubit<DoVisitState> {
  DoVisitCubit({required this.useCase}) : super(DoVisitInitial());

  final DoVisitUseCase useCase;

  void checkIn({required VisitParams params}) async {
    emit(CheckInLoading());
    final result = await useCase(params);
    result?.fold(
        (l) => emit(CheckOutFailed(error: ErrorModel(message: l.messsage))),
        (r) => emit(CheckInSuccess(data: r.data)));
  }

  void checkOut({required VisitParams params}) async {
    emit(CheckOutLoading());
    final result = await useCase(params);
    result?.fold(
      (l) => CheckOutFailed(error: ErrorModel(message: l.messsage)),
      (r) => emit(
        CheckOutSuccess(data: r.data),
      ),
    );
  }
}
