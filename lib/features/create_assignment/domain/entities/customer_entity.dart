import 'package:equatable/equatable.dart';
import 'package:taskmen/features/create_planning/domain/entity/sales_entity.dart';

class CustomersEntity {
  final List<CustomerDatumEntity> data;

  CustomersEntity({
    required this.data,
  });
}

class CustomerDatumEntity extends Equatable {
  final int id;
  final int companyId;
  final String name;
  final String phone;
  final String pic;
  final String address;
  final dynamic lang;
  final dynamic lat;
  final dynamic createdAt;
  final dynamic updatedAt;
  final dynamic deletedAt;
  final SalesDatumEntity? sales;

  const CustomerDatumEntity(
      {required this.id,
      required this.companyId,
      required this.name,
      required this.phone,
      required this.pic,
      required this.address,
      required this.lang,
      required this.lat,
      required this.createdAt,
      required this.updatedAt,
      required this.deletedAt,
      required this.sales});

  @override
  List<Object?> get props => [
        id,
        companyId,
        name,
        phone,
        pic,
        address,
        lang,
        lat,
        createdAt,
        updatedAt,
        deletedAt,
        sales
      ];
}
