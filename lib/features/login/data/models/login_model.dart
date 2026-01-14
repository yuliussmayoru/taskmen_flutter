import 'package:taskmen/features/login/domain/entities/login_entity.dart';

class LoginModel extends LoginEntity {
  const LoginModel({required super.message, required super.data});

  factory LoginModel.fromJson(Map<String, dynamic> json) => LoginModel(
      message: json['message'], data: LoginDatumModel.fromJson(json['data']));
}

class LoginDatumModel extends LoginDatumEntity {
  const LoginDatumModel({required super.token, required super.roleType});

  factory LoginDatumModel.fromJson(Map<String, dynamic> json) =>
      LoginDatumModel(token: json["token"], roleType: json['tipe_role']);
}
