import 'package:dartz/dartz.dart';
import 'package:taskmen/core/error/failures.dart';
import 'package:taskmen/core/platform/network_info.dart';
import 'package:taskmen/core/utils/use_case.dart';
import 'package:taskmen/features/assignments/domain/entities/assignment_entity.dart';
import 'package:taskmen/features/assignments/domain/repositories/assignment_repository.dart';

final class GetAssignmentsUseCase
    extends UseCase<AllAssignmentsEntity, IdParams> {
  final AssignmentRepository repo;
  final NetworkInfo networkInfo;

  GetAssignmentsUseCase({required this.repo, required this.networkInfo});

  @override
  Future<Either<Failure, AllAssignmentsEntity>?> call(IdParams params) async {
    if (!await networkInfo.isConnected) {
      return const Left(ServerFailure('No Internet Connection', 503));
    }
    return repo.getAssignments(params: params);
  }
}
