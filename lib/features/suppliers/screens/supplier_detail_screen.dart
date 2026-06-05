import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/utils/currency_formatter.dart';
import '../../../data/models/supplier_model.dart';
import '../../../navigation/app_routes.dart';

class SupplierDetailScreen extends StatelessWidget {
  const SupplierDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final SupplierModel? supplier = Get.arguments as SupplierModel?;
    if (supplier == null) return const Scaffold(body: Center(child: Text(AppStrings.noData)));

    return Scaffold(
      appBar: AppBar(
        title: Text(supplier.name),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit),
            onPressed: () => Get.toNamed(AppRoutes.editSupplier, arguments: supplier),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(supplier.name,
                      style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
                  const SizedBox(height: 4),
                  Text(supplier.mobile, style: const TextStyle(color: AppColors.textSecondary)),
                  if (supplier.address != null) Text(supplier.address!),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          if (supplier.outstandingBalance > 0)
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                  color: AppColors.dueTile, borderRadius: BorderRadius.circular(12)),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('বকেয়া', style: TextStyle(fontWeight: FontWeight.w600)),
                  Text(CurrencyFormatter.format(supplier.outstandingBalance),
                      style: const TextStyle(
                          color: AppColors.error, fontWeight: FontWeight.w800, fontSize: 18)),
                ],
              ),
            ),
          const SizedBox(height: 16),
          OutlinedButton.icon(
            icon: const Icon(Icons.list_alt_outlined),
            label: const Text(AppStrings.supplierLedger),
            onPressed: () => Get.toNamed(AppRoutes.supplierLedger, arguments: supplier),
          ),
        ],
      ),
    );
  }
}
