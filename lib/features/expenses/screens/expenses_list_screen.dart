import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/utils/currency_formatter.dart';
import '../../../core/utils/date_formatter.dart';
import '../../../navigation/app_routes.dart';
import '../controllers/expenses_controller.dart';

class ExpensesListScreen extends GetView<ExpensesController> {
  const ExpensesListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text(AppStrings.expenseList)),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Get.toNamed(AppRoutes.addExpense),
        child: const Icon(Icons.add),
      ),
      body: Obx(() => Column(
            children: [
              // Total summary
              Container(
                margin: const EdgeInsets.all(16),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppColors.inventoryTile,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('মোট খরচ', style: TextStyle(fontWeight: FontWeight.w600)),
                    Text(CurrencyFormatter.format(controller.totalExpenses),
                        style: const TextStyle(
                            fontWeight: FontWeight.w800, fontSize: 18, color: AppColors.warning)),
                  ],
                ),
              ),
              Expanded(
                child: ListView.separated(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 80),
                  itemCount: controller.expenses.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 8),
                  itemBuilder: (_, i) {
                    final e = controller.expenses[i];
                    return Card(
                      child: ListTile(
                        leading: CircleAvatar(
                          backgroundColor: AppColors.inventoryTile,
                          child: const Icon(Icons.receipt_outlined, color: AppColors.warning),
                        ),
                        title: Text(e.categoryLabel),
                        subtitle: Text(
                            '${DateFormatter.toDisplay(e.date)}${e.note != null ? ' • ${e.note}' : ''}'),
                        trailing: Text(CurrencyFormatter.format(e.amount),
                            style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 15)),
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
