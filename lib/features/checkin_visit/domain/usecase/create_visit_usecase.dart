import 'package:dartz/dartz.dart';
import 'package:taskmen/core/error/failures.dart';
import 'package:taskmen/core/platform/network_info.dart';
import 'package:taskmen/core/utils/use_case.dart';
import 'package:taskmen/features/checkin_visit/domain/repositories/visit_repository.dart';
import 'package:taskmen/features/login/domain/entities/common_entity.dart';

final class CreateVisitUseCase
    extends UseCase<CommonEntity, CreateVisitParams> {
  final NetworkInfo networkInfo;
  final VisitRepository repo;

  CreateVisitUseCase({required this.networkInfo, required this.repo});

  @override
  Future<Either<Failure, CommonEntity>?> call(CreateVisitParams params) async {
    if (!await networkInfo.isConnected) {
      return const Left(ServerFailure('No Internet Connection', 503));
    }
    return repo.createVisit(params: params);
  }
}

final class CreateVisitParams {
  final int id;
  final bool? checkSupervisor;

  CreateVisitParams({required this.id, this.checkSupervisor});
}
