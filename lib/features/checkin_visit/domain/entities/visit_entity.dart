import 'package:equatable/equatable.dart';
import 'package:taskmen/features/assignments/domain/entities/assignment_entity.dart';
import 'package:taskmen/features/attendance/domain/entities/attendance_entity.dart';

class VisitEntity {
  final List<VisitDatumEntity> data;

  VisitEntity({required this.data});
}

class VisitDatumEntity extends Equatable {
  final int id;
  final int assignmentId;
  final int userId;
  final dynamic inLat;
  final dynamic inLng;
  final String inLocation;
  final dynamic outLat;
  final dynamic outLng;
  final String outLocation;
  final dynamic description;
  final DateTime createdAt;
  final DateTime updatedAt;
  final dynamic dateIn;
  final dynamic dateOut;
  final String? type;
  final int? isVisit;
  final AssignmentDatumEntity? assignment;
  final UserEntity? userData;

  const VisitDatumEntity({
    required this.userData,
    required this.dateIn,
    required this.dateOut,
    required this.type,
    required this.isVisit,
    required this.id,
    required this.assignmentId,
    required this.userId,
    required this.inLat,
    required this.inLng,
    required this.inLocation,
    required this.outLat,
    required this.outLng,
    required this.outLocation,
    required this.description,
    required this.createdAt,
    required this.updatedAt,
    required this.assignment,
  });

  @override
  List<Object?> get props => [
    id,
    assignmentId,
    userId,
    inLat,
    inLng,
    inLocation,
    outLat,
    outLng,
    outLocation,
    description,
    createdAt,
    updatedAt,
    assignment,
    userData,
  ];
}

class VisitByIdEntity {
  final VisitDatumEntity? data;

  VisitByIdEntity({required this.data});
}

class CheckVisitEntity {
  final CheckVisitDatumEntity? data;

  CheckVisitEntity({required this.data});
}

class CheckVisitDatumEntity {
  final String? posisi;
  final String? range;
  final VisitDatumEntity visit;
  final CustomerVisitDatumEntity? customer;

  CheckVisitDatumEntity({
    required this.posisi,
    required this.range,
    required this.visit,
    required this.customer,
  });
}

class CustomerVisitDatumEntity {
  final String? lang;
  final String? lat;

  CustomerVisitDatumEntity({required this.lang, required this.lat});
}
