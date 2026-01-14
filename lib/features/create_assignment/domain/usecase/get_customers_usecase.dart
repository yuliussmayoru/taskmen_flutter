import 'package:dartz/dartz.dart';
import 'package:taskmen/core/error/failures.dart';
import 'package:taskmen/core/platform/network_info.dart';
import 'package:taskmen/core/utils/use_case.dart';
import 'package:taskmen/features/create_assignment/domain/entities/customer_entity.dart';
import 'package:taskmen/features/create_assignment/domain/repositories/customer_repository.dart';

final class GetCustomersUseCase extends UseCase<CustomersEntity, NoParams> {
  final NetworkInfo networkInfo;
  final CustomerRepository repo;

  GetCustomersUseCase({required this.networkInfo, required this.repo});
  @override
  Future<Either<Failure, CustomersEntity>?> call(NoParams params) async {
    if (!await networkInfo.isConnected) {
      return const Left(ServerFailure('No Internet Connection', 503));
    }
    return repo.getCustomers();
  }
}
