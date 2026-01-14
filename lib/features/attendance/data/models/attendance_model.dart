import 'package:taskmen/features/attendance/domain/entities/attendance_entity.dart';

final class AttendanceModel extends AttendanceEntity {
  const AttendanceModel({required super.data});

  factory AttendanceModel.fromJson(
    Map<String, dynamic> json,
  ) => AttendanceModel(
    data: json["data"] == false || json["data"] == null || json["data"] is! Map
        ? null
        : AttendanceDatumModel.fromJson(json["data"]),
  );
}

final class AttendanceCollectionModel extends AttendanceCollectionEntity {
  AttendanceCollectionModel({required super.data});

  factory AttendanceCollectionModel.fromJson(Map<String, dynamic> json) =>
      AttendanceCollectionModel(
        data: List<AttendanceDatumEntity>.from(
          json["data"].map((x) => AttendanceDatumModel.fromJson(x)),
        ),
      );
}

final class AttendanceDatumModel extends AttendanceDatumEntity {
  const AttendanceDatumModel({
    required super.id,
    required super.userId,
    required super.clock,
    required super.inLat,
    required super.inLng,
    required super.inLocation,
    required super.outLat,
    required super.outLng,
    required super.outLocation,
    required super.createdAt,
    required super.updatedAt,
    required super.descriptionIn,
    required super.descriptionOut,
    required super.checkIn,
    required super.checkOut,
    required super.user,
  });

  factory AttendanceDatumModel.fromJson(Map<String, dynamic> json) =>
      AttendanceDatumModel(
        id: json["id"],
        userId: json["user_id"],
        clock: json["clock"],
        inLat: json["in_lat"],
        inLng: json["in_lng"],
        inLocation: json["in_location"],
        outLat: json["out_lat"],
        outLng: json["out_lng"],
        outLocation: json["out_location"],
        checkIn: json["check_in"],
        checkOut: json["check_out"],
        createdAt: DateTime.parse(json["created_at"]),
        updatedAt: DateTime.parse(json["updated_at"]),
        descriptionIn: json["description_in"],
        descriptionOut: json["description_out"],
        user: UserModel.fromJson(json["user"]),
      );
}

final class UserModel extends UserEntity {
  const UserModel({
    required super.id,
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
    required super.isAttendance,
    required super.company,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) => UserModel(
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
    company: (json['company'] == null || json['company'] is! Map)
        ? null
        : CompanyModel.fromJson(json["company"]),
  );
}

final class CompanyModel extends CompanyEntity {
  const CompanyModel({
    required super.id,
    required super.name,
    required super.address,
    required super.logo,
    required super.lang,
    required super.lat,
    required super.createdAt,
    required super.updatedAt,
    required super.deletedAt,
  });

  factory CompanyModel.fromJson(Map<String, dynamic> json) => CompanyModel(
    id: json["id"],
    name: json["name"],
    address: json["address"],
    logo: json["logo"],
    lang: json["lang"],
    lat: json["lat"],
    createdAt: DateTime.parse(json["created_at"]),
    updatedAt: DateTime.parse(json["updated_at"]),
    deletedAt: json["deleted_at"],
  );
}
