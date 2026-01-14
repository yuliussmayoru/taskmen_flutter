import 'package:dartz/dartz.dart';
import 'package:flutter/material.dart';
import 'package:taskmen/core/error/failures.dart';
import 'package:taskmen/core/platform/network_info.dart';
import 'package:taskmen/core/utils/use_case.dart';
import 'package:taskmen/features/login/domain/entities/common_entity.dart';
import 'package:taskmen/features/planning/domain/repositories/planning_repository.dart';

final class CreatePlanningUseCase
    extends UseCase<CommonEntity, PlanningParams> {
  final PlanningRepository repo;
  final NetworkInfo networkInfo;

  CreatePlanningUseCase({required this.repo, required this.networkInfo});
  @override
  Future<Either<Failure, CommonEntity>?> call(params) async {
    if (!await networkInfo.isConnected) {
      return const Left(ServerFailure('No Internet Connection', 503));
    }
    return repo.createPlanning(params: params);
  }
}

final class PlanningParams {
  final String name;
  final int assignToId;
  final DateTimeRange datePeriod;

  PlanningParams(
      {required this.name, required this.assignToId, required this.datePeriod});
}
