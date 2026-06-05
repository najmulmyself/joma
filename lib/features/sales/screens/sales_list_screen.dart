import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/utils/currency_formatter.dart';
import '../../../core/utils/date_formatter.dart';
import '../../../data/models/sale_model.dart';
import '../../../navigation/app_routes.dart';
import '../controllers/sales_controller.dart';

class SalesListScreen extends GetView<SalesController> {
  const SalesListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text(AppStrings.salesList)),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Get.toNamed(AppRoutes.createSale),
        child: const Icon(Icons.add),
      ),
      body: Obx(() => Column(
            children: [
              // Filter chips
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
                child: Row(
                  children: ['today', 'weekly', 'monthly', 'custom'].map((f) {
                    final labels = {
                      'today': AppStrings.today,
                      'weekly': AppStrings.weekly,
                      'monthly': AppStrings.monthly,
                      'custom': AppStrings.custom,
                    };
                    final isSelected = controller.selectedFilter.value == f;
                    return Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: FilterChip(
                        label: Text(labels[f]!),
                        selected: isSelected,
                        onSelected: (_) => controller.setFilter(f),
                        backgroundColor: AppColors.background,
                        selectedColor: AppColors.primaryLight,
                        labelStyle: TextStyle(
                          color: isSelected ? AppColors.primary : AppColors.textSecondary,
                          fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ),
              // Summary row
              Container(
                margin: const EdgeInsets.fromLTRB(16, 0, 16, 8),
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                decoration: BoxDecoration(
                  color: AppColors.saleTile,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('মোট বিক্রয়', style: TextStyle(color: AppColors.textSecondary)),
                    Text(CurrencyFormatter.format(controller.totalSalesAmount),
                        style: const TextStyle(
                            fontWeight: FontWeight.w700, color: AppColors.primary, fontSize: 16)),
                  ],
                ),
              ),
              // Sales list
              Expanded(
                child: controller.filteredSales.isEmpty
                    ? const Center(child: Text(AppStrings.noData))
                    : ListView.separated(
                        padding: const EdgeInsets.fromLTRB(16, 0, 16, 80),
                        itemCount: controller.filteredSales.length,
                        separatorBuilder: (_, __) => const SizedBox(height: 8),
                        itemBuilder: (_, i) {
                          final s = controller.filteredSales[i];
                          return _SaleCard(sale: s);
                        },
                      ),
              ),
            ],
          )),
    );
  }
}

class _SaleCard extends StatelessWidget {
  final SaleModel sale;
  const _SaleCard({required this.sale});

  @override
  Widget build(BuildContext context) {
    final isDue = sale.saleType == SaleType.due;
    return Card(
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: isDue ? AppColors.dueTile : AppColors.profitTile,
          child: Icon(
            isDue ? Icons.pending_actions : Icons.check_circle_outline,
            color: isDue ? AppColors.error : AppColors.success,
          ),
        ),
        title: Text(sale.invoiceNumber,
            style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13)),
        subtitle: Text(
          '${sale.customerName ?? 'সাধারণ বিক্রয়'} • ${DateFormatter.toRelative(sale.createdAt)}',
        ),
        trailing: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(CurrencyFormatter.format(sale.total),
                style: const TextStyle(fontWeight: FontWeight.w700)),
            if (isDue)
              Text('বাকি: ${CurrencyFormatter.format(sale.due)}',
                  style: const TextStyle(fontSize: 11, color: AppColors.error)),
          ],
        ),
        onTap: () => Get.toNamed(AppRoutes.saleDetail, arguments: sale),
      ),
    );
  }
}
