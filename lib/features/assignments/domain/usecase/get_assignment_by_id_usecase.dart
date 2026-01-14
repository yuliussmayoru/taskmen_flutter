import 'package:dartz/dartz.dart';
import 'package:taskmen/core/error/failures.dart';
import 'package:taskmen/core/platform/network_info.dart';
import 'package:taskmen/core/utils/use_case.dart';
import 'package:taskmen/features/assignments/domain/entities/assignment_entity.dart';
import 'package:taskmen/features/assignments/domain/repositories/assignment_repository.dart';

final class GetAssignmentByIdUseCase
    extends UseCase<AssignmentEntity, IdParams> {
  final NetworkInfo networkInfo;
  final AssignmentRepository repo;

  GetAssignmentByIdUseCase({required this.networkInfo, required this.repo});

  @override
  Future<Either<Failure, AssignmentEntity>?> call(IdParams params) async {
    if (!await networkInfo.isConnected) {
      return const Left(ServerFailure('No Internet Connection', 503));
    }
    return repo.getAssignmentById(params: params);
  }
}
