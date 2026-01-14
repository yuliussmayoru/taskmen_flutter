import 'package:taskmen/features/create_planning/domain/entity/sales_entity.dart';

class TotalAssignmentEntity {
  final List<TotalAssignmentDatumEntity> data;

  TotalAssignmentEntity({
    required this.data,
  });
}

class TotalAssignmentDatumEntity {
  final num notDone;
  final num done;
  final SalesDatumEntity sales;

  TotalAssignmentDatumEntity(
      {required this.notDone, required this.done, required this.sales});
}
