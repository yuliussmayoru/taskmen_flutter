import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:taskmen/core/error/model/error.dart';
import 'package:taskmen/core/utils/helpers.dart';
import 'package:taskmen/features/home/domain/entities/product_focus_entity.dart';
import 'package:taskmen/features/home/domain/usecase/get_product_focus_usecase.dart';

part 'get_product_focus_state.dart';

class GetProductFocusCubit extends Cubit<GetProductFocusState> {
  GetProductFocusCubit({required this.useCase})
      : super(GetProductFocusInitial());

  final GetProductFocusUseCase useCase;

  void getProductFocus() async {
    emit(GetProductFocusLoading());
    final result = await useCase(DateTimeRange(
        start: getDaysOfTheWeek()[0], end: getDaysOfTheWeek()[6]));
    result?.fold(
        (l) =>
            emit(GetProductFocusFailed(error: ErrorModel(message: l.messsage))),
        (r) => emit(GetProductFocusSuccess(data: r.data)));
  }
}
