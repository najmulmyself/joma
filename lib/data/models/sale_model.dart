enum SaleType { cash, due }

class SaleItemModel {
  final String productId;
  final String productName;
  final double unitPrice;
  final int quantity;
  final double discount;

  const SaleItemModel({
    required this.productId,
    required this.productName,
    required this.unitPrice,
    required this.quantity,
    this.discount = 0,
  });

  double get subtotal => (unitPrice * quantity) - discount;
}

class SaleModel {
  final String id;
  final String invoiceNumber;
  final SaleType saleType;
  final String? customerId;
  final String? customerName;
  final List<SaleItemModel> items;
  final double subtotal;
  final double discount;
  final double total;
  final double paid;
  final double due;
  final String? notes;
  final DateTime createdAt;

  const SaleModel({
    required this.id,
    required this.invoiceNumber,
    required this.saleType,
    this.customerId,
    this.customerName,
    required this.items,
    required this.subtotal,
    this.discount = 0,
    required this.total,
    required this.paid,
    required this.due,
    this.notes,
    required this.createdAt,
  });
}
