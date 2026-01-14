import 'package:dartz/dartz.dart';
import 'package:taskmen/core/error/failures.dart';
import 'package:taskmen/core/platform/network_info.dart';
import 'package:taskmen/core/utils/use_case.dart';
import 'package:taskmen/features/planning/domain/entity/planning_entity.dart';
import 'package:taskmen/features/planning/domain/repositories/planning_repository.dart';

final class GetPlanningsUseCase
    extends UseCase<AllPlanningEntity, SearchParams> {
  final PlanningRepository repo;
  final NetworkInfo networkInfo;

  GetPlanningsUseCase({required this.networkInfo, required this.repo});

  @override
  Future<Either<Failure, AllPlanningEntity>?> call(SearchParams params) async {
    if (!await networkInfo.isConnected) {
      return const Left(ServerFailure('No Internet Connection', 503));
    }
    return repo.getPlannings(params: params);
  }
}

class SearchParams {
  final String? name;

  const SearchParams({required this.name});
}
