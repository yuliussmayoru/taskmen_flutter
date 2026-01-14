import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:taskmen/core/utils/env_config.dart';

part 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  AuthCubit({required this.prefs}) : super(AuthInitial());

  final SharedPreferences prefs;

  Future<void> credentialCheck() async {
    final isAuthorized = prefs.containsKey(tokenPrefsKey);
    switch (isAuthorized) {
      case true:
        emit(Authorized());
      case false:
        emit(Unathorized());
    }
  }
}
