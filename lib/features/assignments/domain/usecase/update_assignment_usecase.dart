import 'package:dartz/dartz.dart';
import 'package:taskmen/core/error/failures.dart';
import 'package:taskmen/core/platform/network_info.dart';
import 'package:taskmen/core/utils/use_case.dart';
import 'package:taskmen/features/assignments/domain/repositories/assignment_repository.dart';
import 'package:taskmen/features/assignments/domain/usecase/create_assignment_usecase.dart';
import 'package:taskmen/features/login/domain/entities/common_entity.dart';

final class UpdateAssignmentUseCase
    extends UseCase<CommonEntity, AssignmentParams> {
  final AssignmentRepository repo;
  final NetworkInfo networkInfo;

  UpdateAssignmentUseCase({required this.repo, required this.networkInfo});

  @override
  Future<Either<Failure, CommonEntity>?> call(AssignmentParams params) async {
    if (!await networkInfo.isConnected) {
      return const Left(ServerFailure('No Internet Connection', 503));
    }
    return repo.updateAssignment(params: params);
  }
}
