import 'package:dartz/dartz.dart';
import 'package:taskmen/core/error/failures.dart';
import 'package:taskmen/core/platform/network_info.dart';
import 'package:taskmen/core/utils/use_case.dart';
import 'package:taskmen/features/checkin_visit/domain/entities/visit_entity.dart';
import 'package:taskmen/features/checkin_visit/domain/repositories/visit_repository.dart';

final class GetCheckInRangeUseCase
    extends UseCase<CheckVisitEntity, CheckInRangeParams> {
  final VisitRepository repo;
  final NetworkInfo networkInfo;

  GetCheckInRangeUseCase({required this.repo, required this.networkInfo});
  @override
  Future<Either<Failure, CheckVisitEntity>?> call(params) async {
    if (!await networkInfo.isConnected) {
      return const Left(ServerFailure('No Internet Connection', 503));
    }
    return repo.getCheckInRange(params: params);
  }
}

class CheckInRangeParams {
  final dynamic id;
  final double lat;
  final double lon;

  CheckInRangeParams({required this.id, required this.lat, required this.lon});
}
