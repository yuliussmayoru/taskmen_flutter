import 'package:dartz/dartz.dart';
import 'package:flutter/material.dart';
import 'package:taskmen/core/error/failures.dart';
import 'package:taskmen/core/platform/network_info.dart';
import 'package:taskmen/core/utils/use_case.dart';
import 'package:taskmen/features/checkin_visit/domain/entities/visit_entity.dart';
import 'package:taskmen/features/report/domain/repositories/report_repository.dart';

final class GetVisitReportUseCase extends UseCase<VisitEntity, DateTimeRange> {
  final ReportRepository repo;
  final NetworkInfo networkInfo;

  GetVisitReportUseCase({required this.repo, required this.networkInfo});

  @override
  Future<Either<Failure, VisitEntity>?> call(DateTimeRange params) async {
    if (!await networkInfo.isConnected) {
      return const Left(ServerFailure('No Internet Connection', 503));
    }
    return repo.getVisitReport(params: params);
  }
}
