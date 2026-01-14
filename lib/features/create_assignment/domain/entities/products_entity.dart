import 'package:equatable/equatable.dart';

class ProductsEntity {
  final List<ProductDatumEntity> data;

  ProductsEntity({
    required this.data,
  });
}

class ProductDatumEntity extends Equatable {
  final int id;
  final int companyId;
  final String name;

  const ProductDatumEntity({
    required this.id,
    required this.companyId,
    required this.name,
  });

  @override
  List<Object?> get props => [
        id,
        companyId,
        name,
      ];
}
