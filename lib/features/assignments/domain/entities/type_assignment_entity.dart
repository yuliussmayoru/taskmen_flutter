import 'package:equatable/equatable.dart';

class TypeAssignmentEntity {
  final List<TypeAssignmentDatumEntity> data;

  TypeAssignmentEntity({
    required this.data,
  });
}

class TypeAssignmentDatumEntity extends Equatable {
  final int id;
  final String type;

  const TypeAssignmentDatumEntity({
    required this.id,
    required this.type,
  });

  @override
  List<Object?> get props => [
        id,
        type,
      ];
}
