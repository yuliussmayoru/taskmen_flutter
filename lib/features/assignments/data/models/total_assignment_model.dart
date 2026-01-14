import 'package:taskmen/features/assignments/domain/entities/total_assignment_entity.dart';
import 'package:taskmen/features/create_planning/data/models/sales_model.dart';

final class TotalAssignmentModel extends TotalAssignmentEntity {
  TotalAssignmentModel({required super.data});

  factory TotalAssignmentModel.fromJson(Map<String, dynamic> json) =>
      TotalAssignmentModel(
        data: List<TotalAssignmentDatumEntity>.from(
            json["data"].map((x) => TotalAssignmentDatumModel.fromJson(x))),
      );
}

final class TotalAssignmentDatumModel extends TotalAssignmentDatumEntity {
  TotalAssignmentDatumModel(
      {required super.notDone, required super.done, required super.sales});

  factory TotalAssignmentDatumModel.fromJson(Map<String, dynamic> json) =>
      TotalAssignmentDatumModel(
          notDone: json["not_done"],
          done: json["done"],
          sales: SalesDatumModel.fromJson(json['assign']));
}
