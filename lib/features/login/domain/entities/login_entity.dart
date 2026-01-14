import 'package:equatable/equatable.dart';

class LoginEntity extends Equatable {
  final String message;
  final LoginDatumEntity data;

  const LoginEntity({required this.message, required this.data});

  @override
  List<Object?> get props => [message, data];
}

class LoginDatumEntity extends Equatable {
  final String token;
  final String roleType;

  const LoginDatumEntity({required this.token, required this.roleType});

  @override
  List<Object?> get props => [token, roleType];
}
