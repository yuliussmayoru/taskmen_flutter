import 'package:equatable/equatable.dart';

class AttendanceEntity {
  final AttendanceDatumEntity? data;

  const AttendanceEntity({
    required this.data,
  });
}

class AttendanceCollectionEntity {
  final List<AttendanceDatumEntity> data;

  AttendanceCollectionEntity({required this.data});
}

class AttendanceDatumEntity extends Equatable {
  final int id;
  final int userId;
  final int? clock;
  final String inLat;
  final String inLng;
  final String inLocation;
  final String checkIn;
  final String? checkOut;
  final dynamic outLat;
  final dynamic outLng;
  final String? outLocation;
  final DateTime createdAt;
  final DateTime updatedAt;
  final String? descriptionIn;
  final dynamic descriptionOut;
  final UserEntity user;

  const AttendanceDatumEntity({
    required this.id,
    required this.userId,
    required this.clock,
    required this.inLat,
    required this.inLng,
    required this.inLocation,
    required this.checkIn,
    required this.checkOut,
    required this.outLat,
    required this.outLng,
    required this.outLocation,
    required this.createdAt,
    required this.updatedAt,
    required this.descriptionIn,
    required this.descriptionOut,
    required this.user,
  });

  @override
  List<Object?> get props => [
        id,
        userId,
        inLat,
        inLng,
        inLocation,
        outLat,
        outLng,
        outLocation,
        createdAt,
        updatedAt,
        descriptionIn,
        descriptionOut,
        user,
      ];
}

class UserEntity extends Equatable {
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
  final CompanyEntity? company;

  const UserEntity({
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
    required this.company,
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
        company,
      ];
}

class CompanyEntity extends Equatable {
  final int id;
  final String name;
  final String address;
  final String? logo;
  final String lang;
  final String lat;
  final DateTime createdAt;
  final DateTime updatedAt;
  final dynamic deletedAt;

  const CompanyEntity({
    required this.id,
    required this.name,
    required this.address,
    required this.logo,
    required this.lang,
    required this.lat,
    required this.createdAt,
    required this.updatedAt,
    required this.deletedAt,
  });

  @override
  List<Object?> get props => [
        id,
        name,
        address,
        logo,
        lang,
        lat,
        createdAt,
        updatedAt,
        deletedAt,
      ];
}
