import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_strings.dart';
import '../../../navigation/app_routes.dart';
import '../controllers/inventory_controller.dart';

class InventoryScreen extends GetView<InventoryController> {
  const InventoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text(AppStrings.inventory)),
      body: Obx(() => Column(
            children: [
              // Action Row
              Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    Expanded(
                      child: ElevatedButton.icon(
                        icon: const Icon(Icons.add),
                        label: const Text(AppStrings.stockIn),
                        onPressed: () => Get.toNamed(AppRoutes.stockIn),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: OutlinedButton.icon(
                        icon: const Icon(Icons.remove),
                        label: const Text(AppStrings.stockOut),
                        onPressed: () => Get.toNamed(AppRoutes.stockOut),
                      ),
                    ),
                  ],
                ),
              ),
              ListTile(
                leading: const Icon(Icons.history, color: AppColors.primary),
                title: const Text(AppStrings.inventoryHistory),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => Get.toNamed(AppRoutes.inventoryHistory),
              ),
              const Divider(height: 1),
              // Product stock list
              Expanded(
                child: ListView.separated(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
                  itemCount: controller.products.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 8),
                  itemBuilder: (_, i) {
                    final p = controller.products[i];
                    return Card(
                      child: ListTile(
                        title: Text(p.name),
                        subtitle: Text(p.categoryName),
                        trailing: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text('${p.currentStock}',
                                style: TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.w700,
                                    color: p.isLowStock ? AppColors.error : AppColors.success)),
                            Text('মিন: ${p.minStock}',
                                style: const TextStyle(fontSize: 11, color: AppColors.textSecondary)),
                          ],
                        ),
                        onTap: () => Get.toNamed(AppRoutes.productDetail, arguments: p),
                      ),
                    );
                  },
                ),
              ),
            ],
          )),
    );
  }
}
