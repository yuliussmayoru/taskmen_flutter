import 'package:equatable/equatable.dart';
import 'package:taskmen/features/create_assignment/domain/entities/customer_entity.dart';
import 'package:taskmen/features/create_assignment/domain/entities/products_entity.dart';
import 'package:taskmen/features/create_planning/domain/entity/sales_entity.dart';

class AllAssignmentsEntity {
  final List<AssignmentDatumEntity> data;

  AllAssignmentsEntity({
    required this.data,
  });
}

class AssignmentEntity {
  final AssignmentDatumEntity data;

  AssignmentEntity({required this.data});
}

class AssignmentDatumEntity extends Equatable {
  final int id;
  final int customerId;
  final String task;
  final String description;
  final DateTime expectedStartDate;
  final String status;
  final DateTime createdAt;
  final DateTime updatedAt;
  final String type;
  final CustomerDatumEntity? customer;
  final SalesDatumEntity? sales;
  final List<ProductDatumEntity>? products;

  const AssignmentDatumEntity({
    required this.customer,
    required this.sales,
    required this.products,
    required this.type,
    required this.id,
    required this.customerId,
    required this.task,
    required this.description,
    required this.expectedStartDate,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
  });

  @override
  List<Object?> get props => [
        type,
        id,
        customerId,
        task,
        description,
        expectedStartDate,
        status,
        createdAt,
        updatedAt,
        sales,
        products,
        customer
      ];
}
