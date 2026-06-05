class PurchaseItemModel {
  final String productId;
  final String productName;
  final double unitPrice;
  final int quantity;

  const PurchaseItemModel({
    required this.productId,
    required this.productName,
    required this.unitPrice,
    required this.quantity,
  });

  double get subtotal => unitPrice * quantity;
}

class PurchaseModel {
  final String id;
  final String? supplierId;
  final String? supplierName;
  final List<PurchaseItemModel> items;
  final double total;
  final double paid;
  final double due;
  final String? notes;
  final DateTime createdAt;

  const PurchaseModel({
    required this.id,
    this.supplierId,
    this.supplierName,
    required this.items,
    required this.total,
    required this.paid,
    this.due = 0,
    this.notes,
    required this.createdAt,
  });
}
