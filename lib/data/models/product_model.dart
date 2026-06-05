import 'product_variant_model.dart';

class ProductModel {
  final String id;
  final String name;
  final String sku;
  final String? barcode;
  final String categoryId;
  final String categoryName;
  final double purchasePrice;
  final double sellingPrice;
  final double wholesalePrice;
  final int currentStock;
  final int minStock;
  final String? imageUrl;
  final List<ProductVariantModel> variants;
  final DateTime createdAt;

  const ProductModel({
    required this.id,
    required this.name,
    required this.sku,
    this.barcode,
    required this.categoryId,
    required this.categoryName,
    required this.purchasePrice,
    required this.sellingPrice,
    required this.wholesalePrice,
    required this.currentStock,
    required this.minStock,
    this.imageUrl,
    this.variants = const [],
    required this.createdAt,
  });

  bool get isLowStock => currentStock <= minStock;

  double get stockValue => purchasePrice * currentStock;
}
