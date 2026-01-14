import 'dart:convert';

import 'package:equatable/equatable.dart';

ErrorModel errorFromJson(String str) => ErrorModel.fromJson(json.decode(str));

class ErrorModel extends Equatable {
  const ErrorModel({
    this.statusCode,
    this.message,
    this.error,
  });

  final int? statusCode;
  final dynamic message;
  final String? error;

  factory ErrorModel.fromJson(Map<String, dynamic> json) => ErrorModel(
        statusCode: json["statusCode"],
        message:
            json["message"] is List ? json['message'].first : json["message"],
        error: json["error"],
      );

  @override
  List<Object?> get props => [statusCode, message, error];
}
