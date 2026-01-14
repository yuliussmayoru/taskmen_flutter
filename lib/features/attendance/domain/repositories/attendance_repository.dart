import 'package:dartz/dartz.dart';
import 'package:taskmen/core/error/failures.dart';
import 'package:taskmen/core/utils/use_case.dart';
import 'package:taskmen/features/attendance/domain/entities/attendance_entity.dart';
import 'package:taskmen/features/attendance/domain/entities/range_entity.dart';
import 'package:taskmen/features/location/data/entities/location.dart';

import 'package:taskmen/features/login/domain/entities/common_entity.dart';

import '../usecase/do_attendance_usecase.dart';

abstract class AttendanceRepository {
  Future<Either<Failure, CommonEntity>> doAttendance(
      {required AttendanceParams params});
  Future<Either<Failure, RangeEntity>> checkRange({required Location params});
  Future<Either<Failure, AttendanceEntity>> checkAttendance(
      {required IdParams params});
}
