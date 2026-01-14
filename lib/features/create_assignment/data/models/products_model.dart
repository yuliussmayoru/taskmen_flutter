import 'package:taskmen/features/create_assignment/domain/entities/products_entity.dart';

final class ProductsModel extends ProductsEntity {
  ProductsModel({required super.data});

  factory ProductsModel.fromJson(Map<String, dynamic> json) => ProductsModel(
        data: List<ProductDatumEntity>.from(
            json["data"].map((x) => ProductDatumModel.fromJson(x))),
      );
}

final class ProductDatumModel extends ProductDatumEntity {
  const ProductDatumModel(
      {required super.id, required super.companyId, required super.name});

  factory ProductDatumModel.fromJson(Map<String, dynamic> json) =>
      ProductDatumModel(
        id: json["id"],
        companyId: json["company_id"],
        name: json["name"],
      );
}
