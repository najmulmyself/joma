enum StockAction { purchase, sale, manualIn, manualOut, damage, expiry, customerReturn }

class InventoryLogModel {
  final String id;
  final String productId;
  final String productName;
  final StockAction action;
  final int quantity; // positive = in, negative = out
  final String? referenceId; // sale/purchase id
  final String? note;
  final DateTime createdAt;

  const InventoryLogModel({
    required this.id,
    required this.productId,
    required this.productName,
    required this.action,
    required this.quantity,
    this.referenceId,
    this.note,
    required this.createdAt,
  });

  String get actionLabel {
    switch (action) {
      case StockAction.purchase:
        return 'ক্রয়';
      case StockAction.sale:
        return 'বিক্রয়';
      case StockAction.manualIn:
        return 'ম্যানুয়াল যোগ';
      case StockAction.manualOut:
        return 'ম্যানুয়াল বাদ';
      case StockAction.damage:
        return 'ক্ষতি';
      case StockAction.expiry:
        return 'মেয়াদ শেষ';
      case StockAction.customerReturn:
        return 'ফেরত';
    }
  }
}
