import 'package:dartz/dartz.dart';
import 'package:taskmen/core/error/failures.dart';
import 'package:taskmen/core/platform/network_info.dart';
import 'package:taskmen/core/utils/use_case.dart';
import 'package:taskmen/features/checkin_visit/domain/entities/visit_entity.dart';
import 'package:taskmen/features/checkin_visit/domain/repositories/visit_repository.dart';

final class GetVisitByIdUseCase extends UseCase<VisitByIdEntity, IdParams> {
  final NetworkInfo networkInfo;
  final VisitRepository repo;

  GetVisitByIdUseCase({required this.networkInfo, required this.repo});

  @override
  Future<Either<Failure, VisitByIdEntity>?> call(IdParams params) async {
    if (!await networkInfo.isConnected) {
      return const Left(ServerFailure('No Internet Connection', 503));
    }
    return repo.getVisitById(params: params);
  }
}
