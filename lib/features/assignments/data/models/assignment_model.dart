import 'package:taskmen/features/assignments/domain/entities/assignment_entity.dart';
import 'package:taskmen/features/create_assignment/data/models/customer_model.dart';
import 'package:taskmen/features/create_assignment/data/models/products_model.dart';
import 'package:taskmen/features/create_planning/data/models/sales_model.dart';

import '../../../create_assignment/domain/entities/products_entity.dart';

final class AllAssignmentsModel extends AllAssignmentsEntity {
  AllAssignmentsModel({required super.data});

  factory AllAssignmentsModel.fromJson(Map<String, dynamic> json) =>
      AllAssignmentsModel(
        data: List<AssignmentDatumEntity>.from(
          json["data"].map((x) => AssignmentDatumModel.fromJson(x)),
        ),
      );
}

final class AssignmentModel extends AssignmentEntity {
  AssignmentModel({required super.data});

  factory AssignmentModel.fromJson(Map<String, dynamic> json) =>
      AssignmentModel(data: AssignmentDatumModel.fromJson(json["data"]));
}

final class AssignmentDatumModel extends AssignmentDatumEntity {
  const AssignmentDatumModel({
    required super.id,
    required super.customerId,
    required super.task,
    required super.description,
    required super.expectedStartDate,
    required super.status,
    required super.createdAt,
    required super.updatedAt,
    required super.type,
    required super.customer,
    required super.sales,
    required super.products,
  });

  factory AssignmentDatumModel.fromJson(Map<String, dynamic> json) =>
      AssignmentDatumModel(
        id: json["id"],
        customerId: json["customer_id"],
        task: json["task"],
        description: json["description"],
        expectedStartDate: DateTime.parse(json["expected_start_date"]),
        status: json["status"],
        createdAt: DateTime.parse(json["created_at"]),
        updatedAt: DateTime.parse(json["updated_at"]),
        type: json["type"],
        products: json["products"] == null
            ? null
            : List<ProductDatumEntity>.from(
                json["products"].map((x) => ProductDatumModel.fromJson(x)),
              ),
        sales:
            (json["assign_to_sales"] != null && json["assign_to_sales"] is Map)
            ? SalesDatumModel.fromJson(json["assign_to_sales"])
            : null,
        customer: (json["customer"] == null || json["customer"] is! Map)
            ? null
            : CustomerDatumModel.fromJson(json["customer"]),
      );
}
