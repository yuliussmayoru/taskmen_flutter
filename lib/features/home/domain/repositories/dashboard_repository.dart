import 'package:dartz/dartz.dart';
import 'package:flutter/material.dart';
import 'package:taskmen/core/error/failures.dart';
import 'package:taskmen/features/assignments/domain/entities/total_assignment_entity.dart';
import 'package:taskmen/features/home/domain/entities/product_focus_entity.dart';

abstract class DashboardRepository {
  Future<Either<Failure, TotalAssignmentEntity>> getTotalAssignment();
  Future<Either<Failure, ProductFocusEntity>> getProductFocus(
      {required DateTimeRange params});
}
