import 'package:taskmen/features/assignments/domain/entities/type_assignment_entity.dart';

final class TypeAssignmentModel extends TypeAssignmentEntity {
  TypeAssignmentModel({required super.data});

  factory TypeAssignmentModel.fromJson(Map<String, dynamic> json) =>
      TypeAssignmentModel(
        data: List<TypeAssignmentDatumEntity>.from(
            json["data"].map((x) => TypeAssignmentDatumModel.fromJson(x))),
      );
}

final class TypeAssignmentDatumModel extends TypeAssignmentDatumEntity {
  const TypeAssignmentDatumModel({required super.id, required super.type});

  factory TypeAssignmentDatumModel.fromJson(Map<String, dynamic> json) =>
      TypeAssignmentDatumModel(
        id: json["id"],
        type: json["type"],
      );
}
