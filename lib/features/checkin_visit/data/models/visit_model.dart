import 'package:taskmen/features/assignments/data/models/assignment_model.dart';
import 'package:taskmen/features/attendance/data/models/attendance_model.dart';
import 'package:taskmen/features/checkin_visit/domain/entities/visit_entity.dart';

final class VisitModel extends VisitEntity {
  VisitModel({required super.data});

  factory VisitModel.fromJson(Map<String, dynamic> json) => VisitModel(
    data: List<VisitDatumEntity>.from(
      json["data"].map((x) => VisitDatumModel.fromJson(x)),
    ),
  );
}

final class VisitDatumModel extends VisitDatumEntity {
  const VisitDatumModel({
    required super.id,
    required super.assignmentId,
    required super.userData,
    required super.userId,
    required super.inLat,
    required super.inLng,
    required super.inLocation,
    required super.outLat,
    required super.outLng,
    required super.outLocation,
    required super.description,
    required super.createdAt,
    required super.updatedAt,
    required super.assignment,
    required super.dateIn,
    required super.dateOut,
    required super.type,
    required super.isVisit,
  });

  factory VisitDatumModel.fromJson(Map<String, dynamic> json) =>
      VisitDatumModel(
        id: json["id"],
        assignmentId: json["assignment_id"],
        userId: json["user_id"],
        inLat: json["in_lat"],
        inLng: json["in_lng"],
        inLocation: json["in_location"],
        outLat: json["out_lat"],
        outLng: json["out_lng"],
        outLocation: json["out_location"],
        description: json["description"],
        createdAt: DateTime.parse(json["created_at"]),
        updatedAt: DateTime.parse(json["updated_at"]),
        assignment: (json["assignment"] == null || json["assignment"] is! Map)
            ? null
            : AssignmentDatumModel.fromJson(json["assignment"]),
        dateIn: json["date_in"],
        userData: (json["user"] == null || json["user"] is! Map)
            ? null
            : UserModel.fromJson(json['user']),
        dateOut: json["date_out"],
        type: json["tipe"],
        isVisit: json["is_visit"],
      );
}

final class VisitByIdModel extends VisitByIdEntity {
  VisitByIdModel({required super.data});

  factory VisitByIdModel.fromJson(Map<String, dynamic> json) => VisitByIdModel(
    data: json["data"] != null ? VisitDatumModel.fromJson(json["data"]) : null,
  );
}

final class CheckVisitModel extends CheckVisitEntity {
  CheckVisitModel({required super.data});

  factory CheckVisitModel.fromJson(Map<String, dynamic> json) =>
      CheckVisitModel(
        data: json["data"] != null
            ? CheckVisitDatumModel.fromJson(json["data"])
            : null,
      );
}

final class CheckVisitDatumModel extends CheckVisitDatumEntity {
  CheckVisitDatumModel({
    required super.posisi,
    required super.range,
    required super.visit,
    required super.customer,
  });

  factory CheckVisitDatumModel.fromJson(Map<String, dynamic> json) =>
      CheckVisitDatumModel(
        posisi: json["posisi"],
        range: json["range"],
        visit: VisitDatumModel.fromJson(json["visit"]),
        customer: (json["customer"] == null || json["customer"] is! Map)
            ? null
            : CustomerVisitDatumModel.fromJson(json["customer"]),
      );
}

final class CustomerVisitDatumModel extends CustomerVisitDatumEntity {
  CustomerVisitDatumModel({required super.lang, required super.lat});

  factory CustomerVisitDatumModel.fromJson(Map<String, dynamic> json) =>
      CustomerVisitDatumModel(lang: json["lang"], lat: json["lat"]);
}
