import 'package:dartz/dartz.dart';
import 'package:taskmen/core/error/failures.dart';
import 'package:taskmen/features/login/domain/entities/common_entity.dart';
import 'package:taskmen/features/planning/domain/entity/planning_entity.dart';
import 'package:taskmen/features/planning/domain/usecase/create_planning_usecase.dart';
import 'package:taskmen/features/planning/domain/usecase/get_plannings_usecase.dart';

abstract class PlanningRepository {
  Future<Either<Failure, AllPlanningEntity>> getPlannings(
      {required SearchParams params});
  Future<Either<Failure, CommonEntity>> createPlanning(
      {required PlanningParams params});
}
