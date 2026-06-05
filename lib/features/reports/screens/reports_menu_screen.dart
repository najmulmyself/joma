import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_strings.dart';
import '../../../navigation/app_routes.dart';

class ReportsMenuScreen extends StatelessWidget {
  const ReportsMenuScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final items = [
      _ReportItem(icon: Icons.bar_chart, label: AppStrings.salesReport, route: AppRoutes.salesReport, color: AppColors.saleTile, iconColor: AppColors.primary),
      _ReportItem(icon: Icons.inventory_2_outlined, label: AppStrings.inventoryReport, route: AppRoutes.inventoryReport, color: AppColors.inventoryTile, iconColor: AppColors.warning),
      _ReportItem(icon: Icons.account_balance_wallet_outlined, label: AppStrings.dueReport, route: AppRoutes.dueReport, color: AppColors.dueTile, iconColor: AppColors.error),
      _ReportItem(icon: Icons.trending_up, label: AppStrings.profitReport, route: AppRoutes.profitReport, color: AppColors.profitTile, iconColor: AppColors.success),
    ];

    return Scaffold(
      appBar: AppBar(title: const Text(AppStrings.reports)),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: items.length,
        separatorBuilder: (_, __) => const SizedBox(height: 12),
        itemBuilder: (_, i) {
          final item = items[i];
          return GestureDetector(
            onTap: () => Get.toNamed(item.route),
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: item.color,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  CircleAvatar(
                    backgroundColor: Colors.white,
                    child: Icon(item.icon, color: item.iconColor),
                  ),
                  const SizedBox(width: 16),
                  Text(item.label,
                      style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
                  const Spacer(),
                  Icon(Icons.chevron_right, color: item.iconColor),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class _ReportItem {
  final IconData icon;
  final String label;
  final String route;
  final Color color;
  final Color iconColor;
  const _ReportItem({required this.icon, required this.label, required this.route, required this.color, required this.iconColor});
}
