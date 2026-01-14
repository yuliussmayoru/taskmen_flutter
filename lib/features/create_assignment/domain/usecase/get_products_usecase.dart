import 'package:dartz/dartz.dart';
import 'package:taskmen/core/error/failures.dart';
import 'package:taskmen/core/platform/network_info.dart';
import 'package:taskmen/core/utils/use_case.dart';
import 'package:taskmen/features/create_assignment/domain/entities/products_entity.dart';
import 'package:taskmen/features/create_assignment/domain/repositories/products_repository.dart';

final class GetProductsUseCase extends UseCase<ProductsEntity, NoParams> {
  final ProductsRepository repo;
  final NetworkInfo networkInfo;

  GetProductsUseCase({required this.repo, required this.networkInfo});
  @override
  Future<Either<Failure, ProductsEntity>?> call(NoParams params) async {
    if (!await networkInfo.isConnected) {
      return const Left(ServerFailure('No Internet Connection', 503));
    }
    return repo.getProducts();
  }
}
