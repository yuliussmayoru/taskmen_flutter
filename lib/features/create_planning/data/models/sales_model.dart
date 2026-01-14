import 'package:taskmen/features/create_planning/domain/entity/sales_entity.dart';

final class SalesModel extends SalesEntity {
  SalesModel({required super.data});

  factory SalesModel.fromJson(Map<String, dynamic> json) => SalesModel(
        data: List<SalesDatumEntity>.from(
            json["data"].map((x) => SalesDatumModel.fromJson(x))),
      );
}

final class SalesDatumModel extends SalesDatumEntity {
  const SalesDatumModel(
      {required super.id,
      required super.name,
      required super.emailVerifiedAt,
      required super.createdAt,
      required super.updatedAt,
      required super.deletedAt,
      required super.userRoleId,
      required super.companyId,
      required super.superiorId,
      required super.username,
      required super.employeeNumber,
      required super.isAttendance});

  factory SalesDatumModel.fromJson(Map<String, dynamic> json) =>
      SalesDatumModel(
        id: json["id"],
        name: json["name"],
        emailVerifiedAt: json["email_verified_at"],
        createdAt: DateTime.parse(json["created_at"]),
        updatedAt: DateTime.parse(json["updated_at"]),
        deletedAt: json["deleted_at"],
        userRoleId: json["user_role_id"],
        companyId: json["company_id"],
        superiorId: json["superior_id"],
        username: json["username"],
        employeeNumber: json["employee_number"],
        isAttendance: json["is_attendance"],
      );
}
