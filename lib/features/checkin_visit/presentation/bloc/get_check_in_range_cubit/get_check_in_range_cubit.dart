import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:taskmen/features/checkin_visit/domain/entities/visit_entity.dart';
import 'package:taskmen/features/checkin_visit/domain/usecase/get_checkin_range_usecase.dart';

import '../../../../../core/error/model/error.dart';

part 'get_check_in_range_state.dart';

class GetCheckInRangeCubit extends Cubit<GetCheckInRangeState> {
  GetCheckInRangeCubit({required this.useCase})
      : super(GetCheckInRangeInitial());

  final GetCheckInRangeUseCase useCase;

  Future<void> getCheckInRange({required CheckInRangeParams params}) async {
    emit(GetCheckInRangeLoading());
    final result = await useCase(params);
    result?.fold(
        (l) =>
            emit(GetCheckInRangeFailed(error: ErrorModel(message: l.messsage))),
        (r) => emit(GetCheckInRangeSuccess(data: r.data)));
  }
}
