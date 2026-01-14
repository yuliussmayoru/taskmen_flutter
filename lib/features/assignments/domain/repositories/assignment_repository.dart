import 'package:dartz/dartz.dart';
import 'package:taskmen/core/error/failures.dart';
import 'package:taskmen/core/utils/use_case.dart';
import 'package:taskmen/features/assignments/domain/entities/assignment_entity.dart';
import 'package:taskmen/features/assignments/domain/entities/type_assignment_entity.dart';
import 'package:taskmen/features/assignments/domain/usecase/create_assignment_usecase.dart';
import 'package:taskmen/features/login/domain/entities/common_entity.dart';

import '../usecase/get_dashboard_assignments_usecase.dart';

abstract class AssignmentRepository {
  Future<Either<Failure, AllAssignmentsEntity>> getAssignments(
      {required IdParams params});
  Future<Either<Failure, AssignmentEntity>> getAssignmentById(
      {required IdParams params});
  Future<Either<Failure, CommonEntity>> createAssignment(
      {required AssignmentParams params});
  Future<Either<Failure, TypeAssignmentEntity>> getTypeAssignment();
  Future<Either<Failure, CommonEntity>> updateAssignment(
      {required AssignmentParams params});
  Future<Either<Failure, AllAssignmentsEntity>> getDashboardAssignments(
      {required FilterParams params});
}
