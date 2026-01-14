import 'package:taskmen/features/attendance/domain/entities/range_entity.dart';

final class RangeModel extends RangeEntity {
  const RangeModel({required super.data});

  factory RangeModel.fromJson(Map<String, dynamic> json) => RangeModel(
    data: (json["data"] != null && json["data"] is Map)
        ? RangeDatumModel.fromJson(json["data"])
        : const RangeDatumModel(
            jarak: 0.0,
            satuan: '-',
            range: 'false',
            cabangLat: '0',
            cabangLang: '0',
          ),
  );
}

final class RangeDatumModel extends RangeEntityDatum {
  const RangeDatumModel({
    required super.jarak,
    required super.satuan,
    required super.range,
    required super.cabangLat,
    required super.cabangLang,
  });

  factory RangeDatumModel.fromJson(Map<String, dynamic> json) =>
      RangeDatumModel(
        jarak: json["jarak"]?.toDouble(),
        satuan: json["satuan"],
        range: json["range"],
        cabangLat: json["cabang_lat"],
        cabangLang: json["cabang_lang"],
      );
}
