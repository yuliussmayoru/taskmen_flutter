import 'package:dartz/dartz.dart';
import 'package:taskmen/core/error/failures.dart';
import 'package:taskmen/core/platform/network_info.dart';
import 'package:taskmen/core/utils/use_case.dart';
import 'package:taskmen/features/login/domain/entities/login_entity.dart';
import 'package:taskmen/features/login/domain/repositories/auth_repository.dart';

class LoginUseCase extends UseCase<LoginEntity, LoginParams> {
  final AuthRepository repo;
  final NetworkInfo networkInfo;

  LoginUseCase({required this.networkInfo, required this.repo});
  @override
  Future<Either<Failure, LoginEntity>?> call(params) async {
    if (!await networkInfo.isConnected) {
      return const Left(ServerFailure('No Internet Connection', 503));
    }
    return repo.login(params: params);
  }
}

class LoginParams {
  final String username;
  final String password;

  LoginParams({required this.username, required this.password});
}
