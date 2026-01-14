import 'package:dartz/dartz.dart';
import 'package:taskmen/core/error/failures.dart';
import 'package:taskmen/features/create_planning/domain/entity/sales_entity.dart';

abstract class SalesRepository {
  Future<Either<Failure, SalesEntity>> getSales();
}
