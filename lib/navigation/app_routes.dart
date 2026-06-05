class AppRoutes {
  AppRoutes._();

  // Auth
  static const String splash = '/splash';
  static const String login = '/login';
  static const String otp = '/otp';

  // Shell (bottom nav host)
  static const String shell = '/shell';

  // Dashboard
  static const String dashboard = '/dashboard';

  // Products
  static const String productList = '/products';
  static const String addProduct = '/products/add';
  static const String editProduct = '/products/edit';
  static const String productDetail = '/products/detail';

  // Inventory
  static const String inventory = '/inventory';
  static const String stockIn = '/inventory/stock-in';
  static const String stockOut = '/inventory/stock-out';
  static const String inventoryHistory = '/inventory/history';

  // Sales
  static const String salesList = '/sales';
  static const String createSale = '/sales/create';
  static const String saleDetail = '/sales/detail';

  // Purchases
  static const String purchaseList = '/purchases';
  static const String createPurchase = '/purchases/create';
  static const String purchaseDetail = '/purchases/detail';

  // Customers
  static const String customerList = '/customers';
  static const String addCustomer = '/customers/add';
  static const String editCustomer = '/customers/edit';
  static const String customerDetail = '/customers/detail';
  static const String customerLedger = '/customers/ledger';

  // Suppliers
  static const String supplierList = '/suppliers';
  static const String addSupplier = '/suppliers/add';
  static const String editSupplier = '/suppliers/edit';
  static const String supplierDetail = '/suppliers/detail';
  static const String supplierLedger = '/suppliers/ledger';

  // Expenses
  static const String expenseList = '/expenses';
  static const String addExpense = '/expenses/add';

  // Reports
  static const String reportsMenu = '/reports';
  static const String salesReport = '/reports/sales';
  static const String inventoryReport = '/reports/inventory';
  static const String dueReport = '/reports/due';
  static const String profitReport = '/reports/profit';

  // Settings
  static const String settings = '/settings';
}
