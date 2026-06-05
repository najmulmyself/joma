import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/utils/currency_formatter.dart';
import '../../../navigation/app_routes.dart';
import '../controllers/customers_controller.dart';

class CustomersListScreen extends GetView<CustomersController> {
  const CustomersListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text(AppStrings.customerList)),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Get.toNamed(AppRoutes.addCustomer),
        child: const Icon(Icons.person_add),
      ),
      body: Obx(() => Column(
            children: [
              // Search
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
                child: TextField(
                  onChanged: controller.search,
                  decoration: const InputDecoration(
                    hintText: AppStrings.search,
                    prefixIcon: Icon(Icons.search),
                  ),
                ),
              ),
              // Due summary
              Container(
                margin: const EdgeInsets.fromLTRB(16, 0, 16, 8),
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                decoration: BoxDecoration(
                  color: AppColors.dueTile,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('মোট বাকি পাওনা',
                        style: TextStyle(color: AppColors.textSecondary)),
                    Text(CurrencyFormatter.format(controller.totalDues),
                        style: const TextStyle(
                            fontWeight: FontWeight.w700, color: AppColors.error, fontSize: 16)),
                  ],
                ),
              ),
              // List
              Expanded(
                child: controller.filteredCustomers.isEmpty
                    ? const Center(child: Text(AppStrings.noData))
                    : ListView.separated(
                        padding: const EdgeInsets.fromLTRB(16, 0, 16, 80),
                        itemCount: controller.filteredCustomers.length,
                        separatorBuilder: (_, __) => const SizedBox(height: 8),
                        itemBuilder: (_, i) {
                          final c = controller.filteredCustomers[i];
                          return Card(
                            child: ListTile(
                              leading: CircleAvatar(
                                backgroundColor: AppColors.primaryLight,
                                child: Text(c.name[0],
                                    style: const TextStyle(
                                        color: AppColors.primary,
                                        fontWeight: FontWeight.w700)),
                              ),
                              title: Text(c.name),
                              subtitle: Text(c.mobile),
                              trailing: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  if (c.totalDue > 0) ...[
                                    Text(CurrencyFormatter.format(c.totalDue),
                                        style: const TextStyle(
                                            color: AppColors.error,
                                            fontWeight: FontWeight.w700)),
                                    const Text('বাকি',
                                        style: TextStyle(
                                            fontSize: 11, color: AppColors.textSecondary)),
                                  ] else
                                    const Text('পরিষ্কার ✓',
                                        style: TextStyle(
                                            color: AppColors.success,
                                            fontWeight: FontWeight.w600,
                                            fontSize: 13)),
                                ],
                              ),
                              onTap: () => Get.toNamed(AppRoutes.customerDetail, arguments: c),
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
