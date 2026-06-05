import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/utils/currency_formatter.dart';
import '../../../core/utils/date_formatter.dart';
import '../../../navigation/app_routes.dart';
import '../controllers/purchases_controller.dart';

class PurchasesListScreen extends GetView<PurchasesController> {
  const PurchasesListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text(AppStrings.purchaseList)),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Get.toNamed(AppRoutes.createPurchase),
        child: const Icon(Icons.add),
      ),
      body: Obx(() => ListView.separated(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 80),
            itemCount: controller.purchases.length,
            separatorBuilder: (_, __) => const SizedBox(height: 8),
            itemBuilder: (_, i) {
              final p = controller.purchases[i];
              return Card(
                child: ListTile(
                  leading: const CircleAvatar(
                    backgroundColor: AppColors.saleTile,
                    child: Icon(Icons.shopping_cart_outlined, color: AppColors.primary),
                  ),
                  title: Text(p.supplierName ?? 'সাপ্লায়ার নেই'),
                  subtitle: Text(DateFormatter.toRelative(p.createdAt)),
                  trailing: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(CurrencyFormatter.format(p.total),
                          style: const TextStyle(fontWeight: FontWeight.w700)),
                      if (p.due > 0)
                        Text('বাকি: ${CurrencyFormatter.format(p.due)}',
                            style: const TextStyle(fontSize: 11, color: AppColors.error)),
                    ],
                  ),
                  onTap: () => Get.toNamed(AppRoutes.purchaseDetail, arguments: p),
                ),
              );
            },
          )),
    );
  }
}
