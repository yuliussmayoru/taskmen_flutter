import 'package:dartz/dartz.dart';
import 'package:taskmen/core/error/failures.dart';
import 'package:taskmen/features/create_assignment/domain/entities/customer_entity.dart';

abstract class CustomerRepository {
  Future<Either<Failure, CustomersEntity>> getCustomers();
}
