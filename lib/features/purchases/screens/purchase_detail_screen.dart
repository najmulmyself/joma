import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_strings.dart';
import '../../../data/models/purchase_model.dart';
import '../../../core/utils/currency_formatter.dart';
import '../../../core/utils/date_formatter.dart';

class PurchaseDetailScreen extends StatelessWidget {
  const PurchaseDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final PurchaseModel? purchase = Get.arguments as PurchaseModel?;
    if (purchase == null) return const Scaffold(body: Center(child: Text(AppStrings.noData)));

    return Scaffold(
      appBar: AppBar(title: const Text(AppStrings.purchaseDetail)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text('সরবরাহকারী: ${purchase.supplierName ?? '-'}',
              style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 16)),
          const SizedBox(height: 4),
          Text(DateFormatter.toDisplayWithTime(purchase.createdAt),
              style: const TextStyle(color: Colors.grey)),
          const SizedBox(height: 16),
          const Text('পণ্যসমূহ', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 16)),
          const SizedBox(height: 8),
          ...purchase.items.map((item) => ListTile(
                title: Text(item.productName),
                subtitle: Text(
                    '${CurrencyFormatter.format(item.unitPrice)} × ${item.quantity}'),
                trailing: Text(CurrencyFormatter.format(item.subtotal),
                    style: const TextStyle(fontWeight: FontWeight.w700)),
              )),
          const Divider(),
          ListTile(
            title: const Text('মোট', style: TextStyle(fontWeight: FontWeight.w700)),
            trailing: Text(CurrencyFormatter.format(purchase.total),
                style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 16)),
          ),
          if (purchase.due > 0)
            ListTile(
              title: const Text('বাকি', style: TextStyle(color: Colors.red)),
              trailing: Text(CurrencyFormatter.format(purchase.due),
                  style: const TextStyle(color: Colors.red, fontWeight: FontWeight.w700)),
            ),
        ],
      ),
    );
  }
}
