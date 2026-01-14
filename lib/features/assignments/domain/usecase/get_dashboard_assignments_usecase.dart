import 'package:dartz/dartz.dart';
import 'package:flutter_neumorphic_plus/flutter_neumorphic.dart';
import 'package:taskmen/core/error/failures.dart';
import 'package:taskmen/core/utils/use_case.dart';
import 'package:taskmen/features/assignments/domain/entities/assignment_entity.dart';

import '../../../../core/platform/network_info.dart';
import '../repositories/assignment_repository.dart';

final class GetDashboardAssignmentsUseCase
    extends UseCase<AllAssignmentsEntity, FilterParams> {
  final NetworkInfo networkInfo;
  final AssignmentRepository repo;

  GetDashboardAssignmentsUseCase(
      {required this.networkInfo, required this.repo});
  @override
  Future<Either<Failure, AllAssignmentsEntity>?> call(
      FilterParams params) async {
    if (!await networkInfo.isConnected) {
      return const Left(ServerFailure('No Internet Connection', 503));
    }
    return repo.getDashboardAssignments(params: params);
  }
}

final class FilterParams {
  final dynamic id;
  final DateTimeRange? dateRange;
  final DateTime? date;

  FilterParams({this.id, this.dateRange, this.date});
}
