import 'package:taskmen/features/login/domain/entities/common_entity.dart';

class CommonDataModel extends CommonEntity {
  const CommonDataModel({required super.status, required super.message});

  factory CommonDataModel.fromJson(Map<String, dynamic> json) =>
      CommonDataModel(status: json['status'], message: json['message']);
}
