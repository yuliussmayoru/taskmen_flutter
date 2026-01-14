import 'package:equatable/equatable.dart';
import 'package:taskmen/features/create_planning/domain/entity/sales_entity.dart';

class AllPlanningEntity {
  final List<PlanningDatumEntity> data;

  AllPlanningEntity({
    required this.data,
  });
}

class PlanningEntity {
  final PlanningDatumEntity data;

  PlanningEntity({required this.data});
}

class PlanningDatumEntity extends Equatable {
  final int id;
  final String name;
  final String userId;
  final SalesDatumEntity assignTo;
  final String? type;
  final DateTime periodFrom;
  final DateTime periodTo;
  final DateTime createdAt;
  final DateTime updatedAt;

  const PlanningDatumEntity({
    required this.id,
    required this.name,
    required this.userId,
    required this.assignTo,
    required this.type,
    required this.periodFrom,
    required this.periodTo,
    required this.createdAt,
    required this.updatedAt,
  });

  @override
  List<Object?> get props => [
        id,
        name,
        userId,
        assignTo,
        type,
        periodFrom,
        periodTo,
        createdAt,
        updatedAt,
      ];
}
