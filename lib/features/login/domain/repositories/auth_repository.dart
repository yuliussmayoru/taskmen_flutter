import 'package:dartz/dartz.dart';
import 'package:taskmen/core/error/failures.dart';
import 'package:taskmen/features/login/domain/entities/login_entity.dart';
import 'package:taskmen/features/login/domain/usecase/login_usecase.dart';

abstract class AuthRepository {
  Future<Either<Failure, LoginEntity>> login({required LoginParams params});
}
