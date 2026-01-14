import 'package:dartz/dartz.dart';
import 'package:flutter/material.dart';
import 'package:taskmen/core/error/failures.dart';
import 'package:taskmen/features/attendance/domain/entities/attendance_entity.dart';
import 'package:taskmen/features/checkin_visit/domain/entities/visit_entity.dart';

abstract class ReportRepository {
  Future<Either<Failure, AttendanceCollectionEntity>> getAttendanceReport(
      {required DateTimeRange params});
  Future<Either<Failure, VisitEntity>> getVisitReport(
      {required DateTimeRange params});
}
