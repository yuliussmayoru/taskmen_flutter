import 'package:dartz/dartz.dart';
import 'package:taskmen/core/error/failures.dart';
import 'package:taskmen/core/platform/network_info.dart';
import 'package:taskmen/core/utils/use_case.dart';
import 'package:taskmen/features/create_planning/domain/entity/sales_entity.dart';
import 'package:taskmen/features/create_planning/domain/repositories/sales_repository.dart';

final class GetSalesUseCase extends UseCase<SalesEntity, NoParams> {
  final SalesRepository repo;
  final NetworkInfo networkInfo;

  GetSalesUseCase({required this.repo, required this.networkInfo});

  @override
  Future<Either<Failure, SalesEntity>?> call(NoParams params) async {
    if (!await networkInfo.isConnected) {
      return const Left(ServerFailure('No Internet Connection', 503));
    }
    return repo.getSales();
  }
}
