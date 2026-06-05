import 'package:get/get.dart';
import '../features/auth/screens/splash_screen.dart';
import '../features/auth/screens/login_screen.dart';
import '../features/dashboard/bindings/dashboard_binding.dart';
import '../features/products/bindings/products_binding.dart';
import '../features/products/screens/products_list_screen.dart';
import '../features/products/screens/add_edit_product_screen.dart';
import '../features/products/screens/product_detail_screen.dart';
import '../features/inventory/bindings/inventory_binding.dart';
import '../features/inventory/screens/inventory_screen.dart';
import '../features/inventory/screens/stock_in_screen.dart';
import '../features/inventory/screens/stock_out_screen.dart';
import '../features/inventory/screens/inventory_history_screen.dart';
import '../features/sales/bindings/sales_binding.dart';
import '../features/sales/screens/sales_list_screen.dart';
import '../features/sales/screens/create_sale_screen.dart';
import '../features/sales/screens/sale_detail_screen.dart';
import '../features/purchases/bindings/purchases_binding.dart';
import '../features/purchases/screens/purchases_list_screen.dart';
import '../features/purchases/screens/create_purchase_screen.dart';
import '../features/purchases/screens/purchase_detail_screen.dart';
import '../features/customers/bindings/customers_binding.dart';
import '../features/customers/screens/customers_list_screen.dart';
import '../features/customers/screens/add_edit_customer_screen.dart';
import '../features/customers/screens/customer_detail_screen.dart';
import '../features/customers/screens/customer_ledger_screen.dart';
import '../features/suppliers/bindings/suppliers_binding.dart';
import '../features/suppliers/screens/suppliers_list_screen.dart';
import '../features/suppliers/screens/add_edit_supplier_screen.dart';
import '../features/suppliers/screens/supplier_detail_screen.dart';
import '../features/suppliers/screens/supplier_ledger_screen.dart';
import '../features/expenses/bindings/expenses_binding.dart';
import '../features/expenses/screens/expenses_list_screen.dart';
import '../features/expenses/screens/add_expense_screen.dart';
import '../features/reports/bindings/reports_binding.dart';
import '../features/reports/screens/reports_menu_screen.dart';
import '../features/reports/screens/sales_report_screen.dart';
import '../features/reports/screens/inventory_report_screen.dart';
import '../features/reports/screens/due_report_screen.dart';
import '../features/reports/screens/profit_report_screen.dart';
import '../features/settings/screens/settings_screen.dart';
import '../shared/bindings/shell_binding.dart';
import '../shared/widgets/main_shell.dart';
import 'app_routes.dart';

class AppPages {
  AppPages._();

  static final List<GetPage> pages = [
    // ── Auth ──────────────────────────────────────────────────────────────
    GetPage(name: AppRoutes.splash, page: () => const SplashScreen()),
    GetPage(name: AppRoutes.login, page: () => const LoginScreen()),

    // ── Shell (Bottom Nav Host) ────────────────────────────────────────────
    GetPage(
      name: AppRoutes.shell,
      page: () => const MainShell(),
      binding: ShellBinding(),
      bindings: [
        DashboardBinding(),
        SalesBinding(),
        InventoryBinding(),
        CustomersBinding(),
      ],
    ),

    // ── Products ──────────────────────────────────────────────────────────
    GetPage(
      name: AppRoutes.productList,
      page: () => const ProductsListScreen(),
      binding: ProductsBinding(),
    ),
    GetPage(name: AppRoutes.addProduct, page: () => const AddEditProductScreen()),
    GetPage(name: AppRoutes.editProduct, page: () => const AddEditProductScreen()),
    GetPage(name: AppRoutes.productDetail, page: () => const ProductDetailScreen()),

    // ── Inventory ─────────────────────────────────────────────────────────
    GetPage(
      name: AppRoutes.inventory,
      page: () => const InventoryScreen(),
      binding: InventoryBinding(),
    ),
    GetPage(name: AppRoutes.stockIn, page: () => const StockInScreen()),
    GetPage(name: AppRoutes.stockOut, page: () => const StockOutScreen()),
    GetPage(
      name: AppRoutes.inventoryHistory,
      page: () => const InventoryHistoryScreen(),
      binding: InventoryBinding(),
    ),

    // ── Sales ─────────────────────────────────────────────────────────────
    GetPage(
      name: AppRoutes.salesList,
      page: () => const SalesListScreen(),
      binding: SalesBinding(),
    ),
    GetPage(name: AppRoutes.createSale, page: () => const CreateSaleScreen()),
    GetPage(name: AppRoutes.saleDetail, page: () => const SaleDetailScreen()),

    // ── Purchases ─────────────────────────────────────────────────────────
    GetPage(
      name: AppRoutes.purchaseList,
      page: () => const PurchasesListScreen(),
      binding: PurchasesBinding(),
    ),
    GetPage(name: AppRoutes.createPurchase, page: () => const CreatePurchaseScreen()),
    GetPage(name: AppRoutes.purchaseDetail, page: () => const PurchaseDetailScreen()),

    // ── Customers ─────────────────────────────────────────────────────────
    GetPage(
      name: AppRoutes.customerList,
      page: () => const CustomersListScreen(),
      binding: CustomersBinding(),
    ),
    GetPage(name: AppRoutes.addCustomer, page: () => const AddEditCustomerScreen()),
    GetPage(name: AppRoutes.editCustomer, page: () => const AddEditCustomerScreen()),
    GetPage(name: AppRoutes.customerDetail, page: () => const CustomerDetailScreen()),
    GetPage(name: AppRoutes.customerLedger, page: () => const CustomerLedgerScreen()),

    // ── Suppliers ─────────────────────────────────────────────────────────
    GetPage(
      name: AppRoutes.supplierList,
      page: () => const SuppliersListScreen(),
      binding: SuppliersBinding(),
    ),
    GetPage(name: AppRoutes.addSupplier, page: () => const AddEditSupplierScreen()),
    GetPage(name: AppRoutes.editSupplier, page: () => const AddEditSupplierScreen()),
    GetPage(name: AppRoutes.supplierDetail, page: () => const SupplierDetailScreen()),
    GetPage(name: AppRoutes.supplierLedger, page: () => const SupplierLedgerScreen()),

    // ── Expenses ──────────────────────────────────────────────────────────
    GetPage(
      name: AppRoutes.expenseList,
      page: () => const ExpensesListScreen(),
      binding: ExpensesBinding(),
    ),
    GetPage(name: AppRoutes.addExpense, page: () => const AddExpenseScreen()),

    // ── Reports ───────────────────────────────────────────────────────────
    GetPage(
      name: AppRoutes.reportsMenu,
      page: () => const ReportsMenuScreen(),
      binding: ReportsBinding(),
    ),
    GetPage(name: AppRoutes.salesReport, page: () => const SalesReportScreen()),
    GetPage(name: AppRoutes.inventoryReport, page: () => const InventoryReportScreen()),
    GetPage(name: AppRoutes.dueReport, page: () => const DueReportScreen()),
    GetPage(name: AppRoutes.profitReport, page: () => const ProfitReportScreen()),

    // ── Settings ──────────────────────────────────────────────────────────
    GetPage(name: AppRoutes.settings, page: () => const SettingsScreen()),
  ];
}
