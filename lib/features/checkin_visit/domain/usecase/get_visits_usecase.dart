import 'package:dartz/dartz.dart';
import 'package:flutter_neumorphic_plus/flutter_neumorphic.dart';
import 'package:taskmen/core/error/failures.dart';
import 'package:taskmen/core/platform/network_info.dart';
import 'package:taskmen/core/utils/use_case.dart';

import 'package:taskmen/features/checkin_visit/domain/entities/visit_entity.dart';
import 'package:taskmen/features/checkin_visit/domain/repositories/visit_repository.dart';

final class GetVisitsUseCase extends UseCase<VisitEntity, DateTimeRange> {
  final NetworkInfo networkInfo;
  final VisitRepository repo;

  GetVisitsUseCase({required this.networkInfo, required this.repo});

  @override
  Future<Either<Failure, VisitEntity>?> call(DateTimeRange params) async {
    if (!await networkInfo.isConnected) {
      return const Left(ServerFailure('No Internet Connection', 503));
    }
    return repo.getVisits(params: params);
  }
}
