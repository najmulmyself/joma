import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/utils/currency_formatter.dart';
import '../../../data/models/customer_model.dart';
import '../../../navigation/app_routes.dart';

class CustomerDetailScreen extends StatelessWidget {
  const CustomerDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final CustomerModel? customer = Get.arguments as CustomerModel?;
    if (customer == null) return const Scaffold(body: Center(child: Text(AppStrings.noData)));

    return Scaffold(
      appBar: AppBar(
        title: Text(customer.name),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit),
            onPressed: () => Get.toNamed(AppRoutes.editCustomer, arguments: customer),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Profile card
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 32,
                    backgroundColor: AppColors.primaryLight,
                    child: Text(customer.name[0],
                        style: const TextStyle(
                            fontSize: 24, fontWeight: FontWeight.w700, color: AppColors.primary)),
                  ),
                  const SizedBox(width: 16),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(customer.name,
                          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
                      Text(customer.mobile,
                          style: const TextStyle(color: AppColors.textSecondary)),
                      if (customer.address != null)
                        Text(customer.address!,
                            style: const TextStyle(color: AppColors.textSecondary, fontSize: 13)),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          // Due info
          if (customer.totalDue > 0)
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.dueTile,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(AppStrings.customerDue,
                      style: TextStyle(fontWeight: FontWeight.w600)),
                  Text(CurrencyFormatter.format(customer.totalDue),
                      style: const TextStyle(
                          color: AppColors.error,
                          fontWeight: FontWeight.w800,
                          fontSize: 18)),
                ],
              ),
            ),
          const SizedBox(height: 16),
          ElevatedButton.icon(
            icon: const Icon(Icons.account_balance_wallet_outlined),
            label: const Text(AppStrings.collectDue),
            onPressed: () {},
          ),
          const SizedBox(height: 8),
          OutlinedButton.icon(
            icon: const Icon(Icons.list_alt_outlined),
            label: const Text(AppStrings.customerLedger),
            onPressed: () => Get.toNamed(AppRoutes.customerLedger, arguments: customer),
          ),
        ],
      ),
    );
  }
}
