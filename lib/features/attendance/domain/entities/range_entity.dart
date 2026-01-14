import 'package:equatable/equatable.dart';

class RangeEntity extends Equatable {
  final RangeEntityDatum data;

  const RangeEntity({
    required this.data,
  });

  @override
  List<Object?> get props => [data];
}

class RangeEntityDatum extends Equatable {
  final double jarak;
  final String satuan;
  final String range;
  final String cabangLat;
  final String cabangLang;

  const RangeEntityDatum({
    required this.jarak,
    required this.satuan,
    required this.range,
    required this.cabangLat,
    required this.cabangLang,
  });

  @override
  List<Object?> get props => [jarak, satuan, range, cabangLat, cabangLang];
}
