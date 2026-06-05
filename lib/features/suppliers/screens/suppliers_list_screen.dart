import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/utils/currency_formatter.dart';
import '../../../navigation/app_routes.dart';
import '../controllers/suppliers_controller.dart';

class SuppliersListScreen extends GetView<SuppliersController> {
  const SuppliersListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text(AppStrings.supplierList)),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Get.toNamed(AppRoutes.addSupplier),
        child: const Icon(Icons.add),
      ),
      body: Obx(() => ListView.separated(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 80),
            itemCount: controller.suppliers.length,
            separatorBuilder: (_, __) => const SizedBox(height: 8),
            itemBuilder: (_, i) {
              final s = controller.suppliers[i];
              return Card(
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundColor: AppColors.primaryLight,
                    child: Text(s.name[0],
                        style: const TextStyle(
                            color: AppColors.primary, fontWeight: FontWeight.w700)),
                  ),
                  title: Text(s.name),
                  subtitle: Text(s.mobile),
                  trailing: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      if (s.outstandingBalance > 0)
                        Text(CurrencyFormatter.format(s.outstandingBalance),
                            style: const TextStyle(color: AppColors.error, fontWeight: FontWeight.w700))
                      else
                        const Text('পরিষ্কার ✓',
                            style: TextStyle(color: AppColors.success, fontWeight: FontWeight.w600)),
                    ],
                  ),
                  onTap: () => Get.toNamed(AppRoutes.supplierDetail, arguments: s),
                ),
              );
            },
          )),
    );
  }
}
