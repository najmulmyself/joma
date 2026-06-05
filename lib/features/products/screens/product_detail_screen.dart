import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/utils/currency_formatter.dart';
import '../../../data/models/product_model.dart';
import '../../../navigation/app_routes.dart';

class ProductDetailScreen extends StatelessWidget {
  const ProductDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final ProductModel? product = Get.arguments as ProductModel?;
    if (product == null) return const Scaffold(body: Center(child: Text(AppStrings.noData)));

    return Scaffold(
      appBar: AppBar(
        title: Text(product.name),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit),
            onPressed: () => Get.toNamed(AppRoutes.editProduct, arguments: product),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _InfoCard(label: AppStrings.productName, value: product.name),
          _InfoCard(label: AppStrings.sku, value: product.sku),
          _InfoCard(label: AppStrings.category, value: product.categoryName),
          _InfoCard(
              label: AppStrings.purchasePrice,
              value: CurrencyFormatter.format(product.purchasePrice)),
          _InfoCard(
              label: AppStrings.sellingPrice,
              value: CurrencyFormatter.format(product.sellingPrice)),
          _InfoCard(
              label: AppStrings.wholesalePrice,
              value: CurrencyFormatter.format(product.wholesalePrice)),
          _InfoCard(
              label: AppStrings.currentStock,
              value: '${product.currentStock}',
              valueColor: product.isLowStock ? AppColors.error : AppColors.success),
          _InfoCard(label: AppStrings.minStock, value: '${product.minStock}'),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  icon: const Icon(Icons.add),
                  label: const Text(AppStrings.stockIn),
                  onPressed: () => Get.toNamed(AppRoutes.stockIn, arguments: product),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: OutlinedButton.icon(
                  icon: const Icon(Icons.remove),
                  label: const Text(AppStrings.stockOut),
                  onPressed: () => Get.toNamed(AppRoutes.stockOut, arguments: product),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          OutlinedButton.icon(
            icon: const Icon(Icons.history),
            label: const Text(AppStrings.inventoryHistory),
            onPressed: () => Get.toNamed(AppRoutes.inventoryHistory, arguments: product),
          ),
        ],
      ),
    );
  }
}

class _InfoCard extends StatelessWidget {
  final String label;
  final String value;
  final Color? valueColor;

  const _InfoCard({required this.label, required this.value, this.valueColor});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: AppColors.divider),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(color: AppColors.textSecondary, fontSize: 14)),
          Text(value,
              style: TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 14,
                  color: valueColor ?? AppColors.textPrimary)),
        ],
      ),
    );
  }
}
