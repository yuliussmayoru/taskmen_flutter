import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_neumorphic_plus/flutter_neumorphic.dart';
import 'package:taskmen/core/error/model/error.dart';
import 'package:taskmen/features/assignments/domain/entities/total_assignment_entity.dart';
import 'package:taskmen/features/home/domain/usecase/get_total_assignment_usecase.dart';

part 'get_total_assignment_state.dart';

class GetTotalAssignmentCubit extends Cubit<GetTotalAssignmentState> {
  GetTotalAssignmentCubit({required this.useCase})
      : super(GetTotalAssignmentInitial());

  final GetTotalAssignmentUseCase useCase;

  void getTotalAssignment({required DateTimeRange dateTimeRange}) async {
    emit(GetTotalAssignmentLoading());
    final result = await useCase(dateTimeRange);
    result?.fold(
        (l) => emit(
            GetTotalAssignmentFailed(error: ErrorModel(message: l.messsage))),
        (r) => emit(GetTotalAssignmentSuccess(data: r.data)));
  }
}
