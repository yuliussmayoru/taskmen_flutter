import 'package:equatable/equatable.dart';

class SalesEntity {
  final List<SalesDatumEntity> data;

  SalesEntity({
    required this.data,
  });
}

class SalesDatumEntity extends Equatable {
  final int id;
  final String name;
  final dynamic emailVerifiedAt;
  final DateTime createdAt;
  final DateTime updatedAt;
  final dynamic deletedAt;
  final int userRoleId;
  final int companyId;
  final int superiorId;
  final String username;
  final String employeeNumber;
  final int isAttendance;

  const SalesDatumEntity({
    required this.id,
    required this.name,
    required this.emailVerifiedAt,
    required this.createdAt,
    required this.updatedAt,
    required this.deletedAt,
    required this.userRoleId,
    required this.companyId,
    required this.superiorId,
    required this.username,
    required this.employeeNumber,
    required this.isAttendance,
  });

  @override
  List<Object?> get props => [
        id,
        name,
        emailVerifiedAt,
        createdAt,
        updatedAt,
        deletedAt,
        userRoleId,
        companyId,
        superiorId,
        username,
        employeeNumber,
        isAttendance,
      ];
}
