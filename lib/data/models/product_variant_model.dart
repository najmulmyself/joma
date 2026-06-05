class ProductVariantModel {
  final String id;
  final String name; // e.g. "100ml", "M", "L"
  final double purchasePrice;
  final double sellingPrice;
  final double wholesalePrice;
  final int currentStock;

  const ProductVariantModel({
    required this.id,
    required this.name,
    required this.purchasePrice,
    required this.sellingPrice,
    required this.wholesalePrice,
    required this.currentStock,
  });
}
