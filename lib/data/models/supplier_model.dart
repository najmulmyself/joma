class SupplierModel {
  final String id;
  final String name;
  final String mobile;
  final String? address;
  final double outstandingBalance;
  final double totalPurchase;
  final DateTime createdAt;

  const SupplierModel({
    required this.id,
    required this.name,
    required this.mobile,
    this.address,
    this.outstandingBalance = 0,
    this.totalPurchase = 0,
    required this.createdAt,
  });
}
