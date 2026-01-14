import 'package:dartz/dartz.dart';
import 'package:taskmen/core/error/failures.dart';
import 'package:taskmen/core/platform/network_info.dart';
import 'package:taskmen/core/utils/use_case.dart';
import 'package:taskmen/features/assignments/domain/entities/type_assignment_entity.dart';
import 'package:taskmen/features/assignments/domain/repositories/assignment_repository.dart';

final class GetTypeAssignmentUseCase
    extends UseCase<TypeAssignmentEntity, NoParams> {
  final AssignmentRepository repo;
  final NetworkInfo networkInfo;

  GetTypeAssignmentUseCase({required this.repo, required this.networkInfo});
  @override
  Future<Either<Failure, TypeAssignmentEntity>?> call(NoParams params) async {
    if (!await networkInfo.isConnected) {
      return const Left(ServerFailure('No Internet Connection', 503));
    }
    return repo.getTypeAssignment();
  }
}
