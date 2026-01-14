import 'package:taskmen/features/create_planning/data/models/sales_model.dart';
import 'package:taskmen/features/planning/domain/entity/planning_entity.dart';

final class AllPlanningModel extends AllPlanningEntity {
  AllPlanningModel({required super.data});

  factory AllPlanningModel.fromJson(Map<String, dynamic> json) =>
      AllPlanningModel(
        data: List<PlanningDatumEntity>.from(
          json["data"].map((x) => PlanningDatumModel.fromJson(x)),
        ),
      );
}

final class PlanningModel extends PlanningEntity {
  PlanningModel({required super.data});

  factory PlanningModel.fromJson(Map<String, dynamic> json) =>
      PlanningModel(data: PlanningDatumModel.fromJson(json["data"]));
}

final class PlanningDatumModel extends PlanningDatumEntity {
  const PlanningDatumModel({
    required super.id,
    required super.name,
    required super.userId,
    required super.assignTo,
    required super.type,
    required super.periodFrom,
    required super.periodTo,
    required super.createdAt,
    required super.updatedAt,
  });

  factory PlanningDatumModel.fromJson(Map<String, dynamic> json) =>
      PlanningDatumModel(
        id: json["id"],
        name: json["name"],
        userId: json["user_id"],
        assignTo:
            (json["assign_to_user"] != null && json["assign_to_user"] is Map)
            ? SalesDatumModel.fromJson(json["assign_to_user"])
            : SalesDatumModel(
                id: 0,
                name: '-',
                emailVerifiedAt: null,
                createdAt: DateTime.now(),
                updatedAt: DateTime.now(),
                deletedAt: null,
                userRoleId: 0,
                companyId: 0,
                superiorId: 0,
                username: '-',
                employeeNumber: '-',
                isAttendance: 0,
              ),
        type: json["type"],
        periodFrom: DateTime.parse(json["period_from"]),
        periodTo: DateTime.parse(json["period_to"]),
        createdAt: DateTime.parse(json["created_at"]),
        updatedAt: DateTime.parse(json["updated_at"]),
      );
}
