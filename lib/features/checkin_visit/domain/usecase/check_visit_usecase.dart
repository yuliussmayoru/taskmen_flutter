import 'package:dartz/dartz.dart';
import 'package:taskmen/core/error/failures.dart';
import 'package:taskmen/core/platform/network_info.dart';
import 'package:taskmen/core/utils/use_case.dart';
import 'package:taskmen/features/checkin_visit/domain/entities/visit_entity.dart';
import 'package:taskmen/features/checkin_visit/domain/repositories/visit_repository.dart';
import 'package:taskmen/features/location/data/entities/location.dart';

final class CheckVisitUseCase extends UseCase<CheckVisitEntity, Location> {
  final NetworkInfo networkInfo;
  final VisitRepository repo;

  CheckVisitUseCase({required this.networkInfo, required this.repo});
  @override
  Future<Either<Failure, CheckVisitEntity>?> call(Location params) async {
    if (!await networkInfo.isConnected) {
      return const Left(ServerFailure('No Internet Connection', 503));
    }
    return repo.checkVisit(params: params);
  }
}
