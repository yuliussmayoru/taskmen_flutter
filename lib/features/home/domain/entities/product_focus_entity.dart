import 'package:equatable/equatable.dart';

import '../../../create_assignment/domain/entities/products_entity.dart';

class ProductFocusEntity {
  final List<ProductFocusDatumEntity> data;

  ProductFocusEntity({
    required this.data,
  });
}

class ProductFocusDatumEntity extends Equatable {
  final int id;
  final int productId;
  final DateTime periodFrom;
  final DateTime periodTo;
  final int position;
  final ProductDatumEntity product;

  const ProductFocusDatumEntity({
    required this.id,
    required this.productId,
    required this.periodFrom,
    required this.periodTo,
    required this.position,
    required this.product,
  });

  @override
  List<Object?> get props => [
        id,
        productId,
        periodFrom,
        periodTo,
        position,
        product,
      ];
}
