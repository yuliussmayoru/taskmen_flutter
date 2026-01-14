import 'package:dartz/dartz.dart';
import 'package:taskmen/core/error/failures.dart';
import 'package:taskmen/core/platform/network_info.dart';
import 'package:taskmen/core/utils/use_case.dart';
import 'package:taskmen/features/assignments/domain/repositories/assignment_repository.dart';
import 'package:taskmen/features/login/domain/entities/common_entity.dart';

final class CreateAssignmentUseCase extends UseCase<CommonEntity, AssignmentParams> {
  final NetworkInfo networkInfo;
  final AssignmentRepository repo;

  CreateAssignmentUseCase({required this.networkInfo, required this.repo});
  @override
  Future<Either<Failure, CommonEntity>?> call(params) async {
    if (!await networkInfo.isConnected) {
      return const Left(ServerFailure('No Internet Connection', 503));
    }
    return repo.createAssignment(params: params);
  }
}

class AssignmentParams {
  final int? id;
  final int customerId;
  final String taskName;
  final String description;
  final String status;
  final dynamic type;
  final DateTime expectedStartDate;
  final List<dynamic> productId;
  final int salesId;
  final String? form;

  const AssignmentParams({
    required this.customerId,
    this.id,
    required this.taskName,
    required this.description,
    required this.status,
    required this.type,
    required this.expectedStartDate,
    required this.salesId,
    required this.productId,
    this.form,
  });
}
