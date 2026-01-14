import 'package:dartz/dartz.dart';
import 'package:taskmen/core/error/failures.dart';
import 'package:taskmen/core/platform/network_info.dart';
import 'package:taskmen/core/utils/use_case.dart';
import 'package:taskmen/features/checkin_visit/domain/entities/visit_entity.dart';
import 'package:taskmen/features/checkin_visit/domain/repositories/visit_repository.dart';

final class DoVisitUseCase extends UseCase<VisitByIdEntity, VisitParams> {
  final VisitRepository repo;
  final NetworkInfo networkInfo;

  DoVisitUseCase({required this.repo, required this.networkInfo});

  @override
  Future<Either<Failure, VisitByIdEntity>?> call(params) async {
    if (!await networkInfo.isConnected) {
      return const Left(ServerFailure('No Internet Connection', 503));
    }
    return repo.doVisit(params: params);
  }
}

final class VisitParams {
  final int id;
  final double lat;
  final double lon;
  final String location;
  final String? type;

  VisitParams(
      {required this.id,
      required this.lat,
      required this.lon,
      this.type,
      required this.location});
}
