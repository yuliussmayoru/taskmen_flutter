import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:taskmen/core/error/model/error.dart';
import 'package:taskmen/features/checkin_visit/domain/entities/visit_entity.dart';
import 'package:taskmen/features/checkin_visit/domain/usecase/check_visit_usecase.dart';
import 'package:taskmen/features/location/data/entities/location.dart';

part 'check_visit_state.dart';

class CheckVisitCubit extends Cubit<CheckVisitState> {
  CheckVisitCubit({required this.useCase}) : super(CheckVisitInitial());

  final CheckVisitUseCase useCase;

  Future<void> checkVisit({required double lat, required double lon}) async {
    emit(CheckVisitLoading());
    final result = await useCase(Location(latitude: lat, longitude: lon));
    result?.fold(
        (l) => emit(CheckVisitFailed(error: ErrorModel(message: l.messsage))),
        (r) => emit(CheckVisitSuccess(data: r.data)));
  }
}
