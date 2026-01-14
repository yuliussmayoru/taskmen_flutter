import 'package:dartz/dartz.dart';
import 'package:flutter_neumorphic_plus/flutter_neumorphic.dart';
import 'package:taskmen/core/error/failures.dart';
import 'package:taskmen/core/utils/use_case.dart';

import 'package:taskmen/features/checkin_visit/domain/entities/visit_entity.dart';
import 'package:taskmen/features/checkin_visit/domain/usecase/check_in_usecase.dart';
import 'package:taskmen/features/checkin_visit/domain/usecase/get_checkin_range_usecase.dart';
import 'package:taskmen/features/location/data/entities/location.dart';
import 'package:taskmen/features/login/domain/entities/common_entity.dart';

import '../usecase/create_visit_usecase.dart';

abstract class VisitRepository {
  Future<Either<Failure, VisitEntity>> getVisits({
    required DateTimeRange params,
  });
  Future<Either<Failure, VisitByIdEntity>> getVisitById({
    required IdParams params,
  });
  Future<Either<Failure, CommonEntity>> createVisit({
    required CreateVisitParams params,
  });
  Future<Either<Failure, CheckVisitEntity>> checkVisit({
    required Location params,
  });
  Future<Either<Failure, VisitByIdEntity>> doVisit({
    required VisitParams params,
  });
  Future<Either<Failure, CheckVisitEntity>> getCheckInRange({
    required CheckInRangeParams params,
  });
}
