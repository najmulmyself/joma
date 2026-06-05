import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../core/constants/app_strings.dart';
import '../../navigation/app_routes.dart';
import '../../features/dashboard/screens/dashboard_screen.dart';
import '../../features/sales/screens/sales_list_screen.dart';
import '../../features/inventory/screens/inventory_screen.dart';
import '../../features/customers/screens/customers_list_screen.dart';
import '../controllers/shell_controller.dart';

class MainShell extends GetView<ShellController> {
  const MainShell({super.key});

  static final List<Widget> _pages = [
    const DashboardScreen(),
    const SalesListScreen(),
    const InventoryScreen(),
    const CustomersListScreen(),
    const _MoreScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Obx(() => Scaffold(
          body: IndexedStack(
            index: controller.currentIndex.value,
            children: _pages,
          ),
          bottomNavigationBar: BottomNavigationBar(
            currentIndex: controller.currentIndex.value,
            onTap: controller.changePage,
            items: const [
              BottomNavigationBarItem(
                icon: Icon(Icons.dashboard_outlined),
                activeIcon: Icon(Icons.dashboard),
                label: AppStrings.navDashboard,
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.point_of_sale_outlined),
                activeIcon: Icon(Icons.point_of_sale),
                label: AppStrings.navSales,
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.inventory_2_outlined),
                activeIcon: Icon(Icons.inventory_2),
                label: AppStrings.navInventory,
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.people_outline),
                activeIcon: Icon(Icons.people),
                label: AppStrings.navCustomers,
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.more_horiz),
                activeIcon: Icon(Icons.more_horiz),
                label: AppStrings.navMore,
              ),
            ],
          ),
        ));
  }
}

class _MoreScreen extends StatelessWidget {
  const _MoreScreen();

  @override
  Widget build(BuildContext context) {
    final items = [
      _MoreItem(icon: Icons.shopping_cart_outlined, label: AppStrings.purchases, route: AppRoutes.purchaseList),
      _MoreItem(icon: Icons.local_shipping_outlined, label: AppStrings.suppliers, route: AppRoutes.supplierList),
      _MoreItem(icon: Icons.account_balance_wallet_outlined, label: AppStrings.expenses, route: AppRoutes.expenseList),
      _MoreItem(icon: Icons.bar_chart_outlined, label: AppStrings.reports, route: AppRoutes.reportsMenu),
      _MoreItem(icon: Icons.settings_outlined, label: AppStrings.settings, route: AppRoutes.settings),
    ];

    return Scaffold(
      appBar: AppBar(title: const Text(AppStrings.navMore)),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: items.length,
        separatorBuilder: (_, __) => const Divider(height: 1),
        itemBuilder: (_, i) {
          final item = items[i];
          return ListTile(
            leading: Icon(item.icon),
            title: Text(item.label),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => Get.toNamed(item.route),
          );
        },
      ),
    );
  }
}

class _MoreItem {
  final IconData icon;
  final String label;
  final String route;
  const _MoreItem({required this.icon, required this.label, required this.route});
}
