import 'package:taskmen/features/create_assignment/data/models/products_model.dart';
import 'package:taskmen/features/home/domain/entities/product_focus_entity.dart';

final class ProductFocusModel extends ProductFocusEntity {
  ProductFocusModel({required super.data});

  factory ProductFocusModel.fromJson(Map<String, dynamic> json) =>
      ProductFocusModel(
        data: List<ProductFocusDatumEntity>.from(
          json["data"].map((x) => ProductFocusDatumModel.fromJson(x)),
        ),
      );
}

final class ProductFocusDatumModel extends ProductFocusDatumEntity {
  const ProductFocusDatumModel({
    required super.id,
    required super.productId,
    required super.periodFrom,
    required super.periodTo,
    required super.position,
    required super.product,
  });

  factory ProductFocusDatumModel.fromJson(Map<String, dynamic> json) =>
      ProductFocusDatumModel(
        id: json["id"],
        productId: json["product_id"],
        periodFrom: DateTime.parse(json["period_from"]),
        periodTo: DateTime.parse(json["period_to"]),
        position: json["position"],
        product: (json["product"] != null && json["product"] is Map)
            ? ProductDatumModel.fromJson(json["product"])
            : const ProductDatumModel(id: 0, companyId: 0, name: '-'),
      );
}
