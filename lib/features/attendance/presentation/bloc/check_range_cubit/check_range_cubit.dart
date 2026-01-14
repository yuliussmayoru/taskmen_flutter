import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:taskmen/core/error/model/error.dart';
import 'package:taskmen/features/attendance/domain/entities/range_entity.dart';
import 'package:taskmen/features/attendance/domain/usecase/check_range_usecase.dart';
import 'package:taskmen/features/location/data/entities/location.dart';

part 'check_range_state.dart';

class CheckRangeCubit extends Cubit<CheckRangeState> {
  CheckRangeCubit({required this.useCase}) : super(CheckRangeInitial());

  final CheckRangeUseCase useCase;

  void checkRange({required Location params}) async {
    emit(CheckRangeLoading());
    final result = await useCase(
        Location(latitude: params.latitude, longitude: params.longitude));
    result?.fold(
      (l) => emit(CheckRangeFailed(error: ErrorModel(message: l.messsage))),
      (r) => emit(
        CheckRangeSuccess(data: r.data),
      ),
    );
  }
}
