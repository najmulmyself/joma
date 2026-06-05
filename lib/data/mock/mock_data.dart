import '../models/category_model.dart';
import '../models/customer_model.dart';
import '../models/expense_model.dart';
import '../models/inventory_log_model.dart';
import '../models/product_model.dart';
import '../models/purchase_model.dart';
import '../models/sale_model.dart';
import '../models/supplier_model.dart';

class MockData {
  MockData._();

  // ─── Categories ──────────────────────────────────────────────────────────
  static final List<CategoryModel> categories = [
    const CategoryModel(id: 'cat1', name: 'কসমেটিক্স', icon: '💄'),
    const CategoryModel(id: 'cat2', name: 'গ্রোসারি', icon: '🛒'),
    const CategoryModel(id: 'cat3', name: 'ইলেকট্রনিক্স', icon: '📱'),
    const CategoryModel(id: 'cat4', name: 'পোশাক', icon: '👕'),
    const CategoryModel(id: 'cat5', name: 'ফার্মেসি', icon: '💊'),
  ];

  // ─── Products ────────────────────────────────────────────────────────────
  static final List<ProductModel> products = [
    ProductModel(
      id: 'p1',
      name: 'নিভিয়া ক্রিম',
      sku: 'COS-001',
      categoryId: 'cat1',
      categoryName: 'কসমেটিক্স',
      purchasePrice: 120,
      sellingPrice: 180,
      wholesalePrice: 150,
      currentStock: 45,
      minStock: 10,
      createdAt: DateTime(2025, 1, 10),
    ),
    ProductModel(
      id: 'p2',
      name: 'লাক্স সাবান',
      sku: 'COS-002',
      categoryId: 'cat1',
      categoryName: 'কসমেটিক্স',
      purchasePrice: 40,
      sellingPrice: 65,
      wholesalePrice: 55,
      currentStock: 8,
      minStock: 10,
      createdAt: DateTime(2025, 1, 15),
    ),
    ProductModel(
      id: 'p3',
      name: 'চিনি (১ কেজি)',
      sku: 'GRO-001',
      categoryId: 'cat2',
      categoryName: 'গ্রোসারি',
      purchasePrice: 110,
      sellingPrice: 130,
      wholesalePrice: 120,
      currentStock: 200,
      minStock: 50,
      createdAt: DateTime(2025, 2, 1),
    ),
    ProductModel(
      id: 'p4',
      name: 'ইয়ারফোন',
      sku: 'ELEC-001',
      categoryId: 'cat3',
      categoryName: 'ইলেকট্রনিক্স',
      purchasePrice: 250,
      sellingPrice: 450,
      wholesalePrice: 380,
      currentStock: 5,
      minStock: 5,
      createdAt: DateTime(2025, 2, 10),
    ),
    ProductModel(
      id: 'p5',
      name: 'টি-শার্ট (M)',
      sku: 'CLO-001',
      categoryId: 'cat4',
      categoryName: 'পোশাক',
      purchasePrice: 200,
      sellingPrice: 350,
      wholesalePrice: 290,
      currentStock: 30,
      minStock: 8,
      createdAt: DateTime(2025, 3, 5),
    ),
  ];

  // ─── Customers ───────────────────────────────────────────────────────────
  static final List<CustomerModel> customers = [
    CustomerModel(
      id: 'c1',
      name: 'রহিম মিয়া',
      mobile: '01712345678',
      address: 'ঢাকা, মিরপুর',
      totalDue: 2500,
      totalPurchase: 12000,
      createdAt: DateTime(2025, 1, 5),
    ),
    CustomerModel(
      id: 'c2',
      name: 'করিম সাহেব',
      mobile: '01987654321',
      address: 'চট্টগ্রাম, হালিশহর',
      totalDue: 0,
      totalPurchase: 8500,
      createdAt: DateTime(2025, 2, 12),
    ),
    CustomerModel(
      id: 'c3',
      name: 'সুমাইয়া বেগম',
      mobile: '01612345678',
      address: 'সিলেট, আম্বরখানা',
      totalDue: 4200,
      totalPurchase: 6700,
      createdAt: DateTime(2025, 3, 20),
    ),
  ];

  // ─── Suppliers ───────────────────────────────────────────────────────────
  static final List<SupplierModel> suppliers = [
    SupplierModel(
      id: 's1',
      name: 'আল-আমিন ট্রেডার্স',
      mobile: '01811111111',
      address: 'ঢাকা, নিউমার্কেট',
      outstandingBalance: 15000,
      totalPurchase: 85000,
      createdAt: DateTime(2025, 1, 1),
    ),
    SupplierModel(
      id: 's2',
      name: 'রাহেলা এন্টারপ্রাইজ',
      mobile: '01922222222',
      address: 'নারায়ণগঞ্জ',
      outstandingBalance: 0,
      totalPurchase: 42000,
      createdAt: DateTime(2025, 2, 14),
    ),
  ];

  // ─── Sales ───────────────────────────────────────────────────────────────
  static final List<SaleModel> sales = [
    SaleModel(
      id: 'sale1',
      invoiceNumber: 'INV-20250601-001',
      saleType: SaleType.cash,
      customerName: 'রহিম মিয়া',
      customerId: 'c1',
      items: const [
        SaleItemModel(productId: 'p1', productName: 'নিভিয়া ক্রিম', unitPrice: 180, quantity: 3),
        SaleItemModel(productId: 'p2', productName: 'লাক্স সাবান', unitPrice: 65, quantity: 5),
      ],
      subtotal: 865,
      discount: 0,
      total: 865,
      paid: 865,
      due: 0,
      createdAt: DateTime.now(),
    ),
    SaleModel(
      id: 'sale2',
      invoiceNumber: 'INV-20250601-002',
      saleType: SaleType.due,
      customerName: 'সুমাইয়া বেগম',
      customerId: 'c3',
      items: const [
        SaleItemModel(productId: 'p3', productName: 'চিনি (১ কেজি)', unitPrice: 130, quantity: 10),
      ],
      subtotal: 1300,
      discount: 100,
      total: 1200,
      paid: 500,
      due: 700,
      createdAt: DateTime.now().subtract(const Duration(hours: 2)),
    ),
    SaleModel(
      id: 'sale3',
      invoiceNumber: 'INV-20250531-001',
      saleType: SaleType.cash,
      items: const [
        SaleItemModel(productId: 'p5', productName: 'টি-শার্ট (M)', unitPrice: 350, quantity: 2),
      ],
      subtotal: 700,
      total: 700,
      paid: 700,
      due: 0,
      createdAt: DateTime.now().subtract(const Duration(days: 1)),
    ),
  ];

  // ─── Purchases ───────────────────────────────────────────────────────────
  static final List<PurchaseModel> purchases = [
    PurchaseModel(
      id: 'pur1',
      supplierId: 's1',
      supplierName: 'আল-আমিন ট্রেডার্স',
      items: const [
        PurchaseItemModel(productId: 'p1', productName: 'নিভিয়া ক্রিম', unitPrice: 120, quantity: 50),
        PurchaseItemModel(productId: 'p2', productName: 'লাক্স সাবান', unitPrice: 40, quantity: 100),
      ],
      total: 10000,
      paid: 8000,
      due: 2000,
      createdAt: DateTime.now().subtract(const Duration(days: 3)),
    ),
    PurchaseModel(
      id: 'pur2',
      supplierId: 's2',
      supplierName: 'রাহেলা এন্টারপ্রাইজ',
      items: const [
        PurchaseItemModel(productId: 'p3', productName: 'চিনি (১ কেজি)', unitPrice: 110, quantity: 200),
      ],
      total: 22000,
      paid: 22000,
      due: 0,
      createdAt: DateTime.now().subtract(const Duration(days: 7)),
    ),
  ];

  // ─── Expenses ────────────────────────────────────────────────────────────
  static final List<ExpenseModel> expenses = [
    ExpenseModel(
      id: 'exp1',
      category: ExpenseCategory.rent,
      amount: 8000,
      note: 'জুন মাসের ভাড়া',
      date: DateTime(2026, 6, 1),
      createdAt: DateTime(2026, 6, 1),
    ),
    ExpenseModel(
      id: 'exp2',
      category: ExpenseCategory.salary,
      amount: 12000,
      note: 'কর্মচারী বেতন',
      date: DateTime(2026, 6, 1),
      createdAt: DateTime(2026, 6, 1),
    ),
    ExpenseModel(
      id: 'exp3',
      category: ExpenseCategory.transport,
      amount: 500,
      date: DateTime(2026, 6, 3),
      createdAt: DateTime(2026, 6, 3),
    ),
  ];

  // ─── Inventory Logs ──────────────────────────────────────────────────────
  static final List<InventoryLogModel> inventoryLogs = [
    InventoryLogModel(
      id: 'log1',
      productId: 'p1',
      productName: 'নিভিয়া ক্রিম',
      action: StockAction.purchase,
      quantity: 50,
      referenceId: 'pur1',
      createdAt: DateTime.now().subtract(const Duration(days: 3)),
    ),
    InventoryLogModel(
      id: 'log2',
      productId: 'p1',
      productName: 'নিভিয়া ক্রিম',
      action: StockAction.sale,
      quantity: -3,
      referenceId: 'sale1',
      createdAt: DateTime.now(),
    ),
    InventoryLogModel(
      id: 'log3',
      productId: 'p2',
      productName: 'লাক্স সাবান',
      action: StockAction.purchase,
      quantity: 100,
      referenceId: 'pur1',
      createdAt: DateTime.now().subtract(const Duration(days: 3)),
    ),
    InventoryLogModel(
      id: 'log4',
      productId: 'p3',
      productName: 'চিনি (১ কেজি)',
      action: StockAction.purchase,
      quantity: 200,
      referenceId: 'pur2',
      createdAt: DateTime.now().subtract(const Duration(days: 7)),
    ),
  ];

  // ─── Dashboard Summary (computed from mock data) ─────────────────────────
  static double get todaySales {
    final today = DateTime.now();
    return sales
        .where((s) =>
            s.createdAt.day == today.day &&
            s.createdAt.month == today.month &&
            s.createdAt.year == today.year)
        .fold(0.0, (sum, s) => sum + s.total);
  }

  static double get todayProfit {
    // Simplified: total - estimated purchase cost (60% of total as placeholder)
    return todaySales * 0.3;
  }

  static double get totalPendingDues {
    return customers.fold(0.0, (sum, c) => sum + c.totalDue);
  }

  static double get totalInventoryValue {
    return products.fold(0.0, (sum, p) => sum + p.stockValue);
  }

  static List<ProductModel> get lowStockProducts {
    return products.where((p) => p.isLowStock).toList();
  }
}
