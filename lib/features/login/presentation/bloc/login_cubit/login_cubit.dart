import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:taskmen/core/error/model/error.dart';
import 'package:taskmen/features/login/domain/usecase/login_usecase.dart';

import '../../../domain/entities/login_entity.dart';

part 'login_state.dart';

class LoginCubit extends Cubit<LoginState> {
  LoginCubit({required this.useCase}) : super(LoginInitial());

  final LoginUseCase useCase;

  void login({required LoginParams params}) async {
    emit(LoginLoading());
    final result = await useCase(
        LoginParams(username: params.username, password: params.password));
    result?.fold(
      (l) => emit(LoginFailed(error: ErrorModel(message: l.messsage))),
      (r) => emit(
        LoginSuccess(data: r),
      ),
    );
  }
}
