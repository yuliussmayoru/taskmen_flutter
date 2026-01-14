import 'package:dartz/dartz.dart';
import 'package:flutter/material.dart';
import 'package:taskmen/core/error/failures.dart';
import 'package:taskmen/core/platform/network_info.dart';
import 'package:taskmen/core/utils/use_case.dart';
import 'package:taskmen/features/attendance/domain/entities/attendance_entity.dart';
import 'package:taskmen/features/report/domain/repositories/report_repository.dart';

final class GetAttendanceReportUseCase
    extends UseCase<AttendanceCollectionEntity, DateTimeRange> {
  final ReportRepository repo;
  final NetworkInfo networkInfo;

  GetAttendanceReportUseCase({required this.repo, required this.networkInfo});

  @override
  Future<Either<Failure, AttendanceCollectionEntity>?> call(
      DateTimeRange params) async {
    if (!await networkInfo.isConnected) {
      return const Left(ServerFailure('No Internet Connection', 503));
    }
    return repo.getAttendanceReport(params: params);
  }
}
