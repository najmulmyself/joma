import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/utils/currency_formatter.dart';
import '../../../navigation/app_routes.dart';
import '../controllers/products_controller.dart';

class ProductsListScreen extends GetView<ProductsController> {
  const ProductsListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(AppStrings.productList),
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {},
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Get.toNamed(AppRoutes.addProduct),
        child: const Icon(Icons.add),
      ),
      body: Obx(() => Column(
            children: [
              // Search Bar
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
                child: TextField(
                  onChanged: controller.search,
                  decoration: InputDecoration(
                    hintText: AppStrings.search,
                    prefixIcon: const Icon(Icons.search),
                    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  ),
                ),
              ),
              // Product List
              Expanded(
                child: controller.filteredProducts.isEmpty
                    ? const Center(child: Text(AppStrings.noData))
                    : ListView.separated(
                        padding: const EdgeInsets.fromLTRB(16, 0, 16, 80),
                        itemCount: controller.filteredProducts.length,
                        separatorBuilder: (_, __) => const SizedBox(height: 8),
                        itemBuilder: (_, i) {
                          final p = controller.filteredProducts[i];
                          return Card(
                            child: ListTile(
                              leading: CircleAvatar(
                                backgroundColor: AppColors.primaryLight,
                                child: Text(p.name[0],
                                    style: const TextStyle(
                                        color: AppColors.primary,
                                        fontWeight: FontWeight.w700)),
                              ),
                              title: Text(p.name),
                              subtitle: Text('${p.categoryName} • SKU: ${p.sku}'),
                              trailing: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  Text(CurrencyFormatter.format(p.sellingPrice),
                                      style: const TextStyle(
                                          fontWeight: FontWeight.w700, color: AppColors.primary)),
                                  Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      if (p.isLowStock)
                                        const Icon(Icons.warning_amber,
                                            size: 14, color: AppColors.error),
                                      Text(' স্টক: ${p.currentStock}',
                                          style: TextStyle(
                                              fontSize: 12,
                                              color: p.isLowStock
                                                  ? AppColors.error
                                                  : AppColors.textSecondary)),
                                    ],
                                  ),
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
