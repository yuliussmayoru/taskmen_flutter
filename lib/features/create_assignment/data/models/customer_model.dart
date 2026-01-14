import 'package:taskmen/features/create_assignment/domain/entities/customer_entity.dart';
import 'package:taskmen/features/create_planning/data/models/sales_model.dart';

final class CustomersModel extends CustomersEntity {
  CustomersModel({required super.data});

  factory CustomersModel.fromJson(Map<String, dynamic> json) => CustomersModel(
    data: List<CustomerDatumEntity>.from(
      json["data"].map((x) => CustomerDatumModel.fromJson(x)),
    ),
  );
}

final class CustomerDatumModel extends CustomerDatumEntity {
  const CustomerDatumModel({
    required super.id,
    required super.companyId,
    required super.name,
    required super.phone,
    required super.pic,
    required super.address,
    required super.lang,
    required super.lat,
    required super.createdAt,
    required super.sales,
    required super.updatedAt,
    required super.deletedAt,
  });

  factory CustomerDatumModel.fromJson(Map<String, dynamic> json) =>
      CustomerDatumModel(
        id: json["id"],
        sales:
            json["sales"] == null ||
                json["sales"] is num ||
                json["sales"] is! Map
            ? null
            : SalesDatumModel.fromJson(json["sales"]),
        companyId: json["company_id"],
        name: json["name"],
        phone: json["phone"],
        pic: json["pic"],
        address: json["address"],
        lang: json["lang"],
        lat: json["lat"],
        createdAt: json["created_at"],
        updatedAt: json["updated_at"],
        deletedAt: json["deleted_at"],
      );
}
