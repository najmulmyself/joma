class CustomerModel {
  final String id;
  final String name;
  final String mobile;
  final String? address;
  final String? notes;
  final double totalDue;
  final double totalPurchase;
  final DateTime createdAt;

  const CustomerModel({
    required this.id,
    required this.name,
    required this.mobile,
    this.address,
    this.notes,
    this.totalDue = 0,
    this.totalPurchase = 0,
    required this.createdAt,
  });
}
