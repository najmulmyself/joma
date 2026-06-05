import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/utils/date_formatter.dart';
import '../controllers/inventory_controller.dart';

class InventoryHistoryScreen extends GetView<InventoryController> {
  const InventoryHistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text(AppStrings.inventoryHistory)),
      body: Obx(() => ListView.separated(
            padding: const EdgeInsets.all(16),
            itemCount: controller.logs.length,
            separatorBuilder: (_, __) => const SizedBox(height: 8),
            itemBuilder: (_, i) {
              final log = controller.logs[i];
              final isIn = log.quantity > 0;
              return Card(
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundColor: isIn ? AppColors.accentLight : AppColors.dueTile,
                    child: Icon(
                      isIn ? Icons.arrow_downward : Icons.arrow_upward,
                      color: isIn ? AppColors.success : AppColors.error,
                      size: 20,
                    ),
                  ),
                  title: Text(log.productName),
                  subtitle: Text(
                      '${log.actionLabel} • ${DateFormatter.toRelative(log.createdAt)}'),
                  trailing: Text(
                    '${isIn ? '+' : ''}${log.quantity}',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                      color: isIn ? AppColors.success : AppColors.error,
                    ),
                  ),
                ),
              );
            },
          )),
    );
  }
}
