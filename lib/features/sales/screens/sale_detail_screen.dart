import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/utils/currency_formatter.dart';
import '../../../core/utils/date_formatter.dart';
import '../../../data/models/sale_model.dart';

class SaleDetailScreen extends StatelessWidget {
  const SaleDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final SaleModel? sale = Get.arguments as SaleModel?;
    if (sale == null) return const Scaffold(body: Center(child: Text(AppStrings.noData)));

    return Scaffold(
      appBar: AppBar(
        title: Text(sale.invoiceNumber),
        actions: [IconButton(icon: const Icon(Icons.share_outlined), onPressed: () {})],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Type Badge
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                decoration: BoxDecoration(
                  color: sale.saleType == SaleType.cash
                      ? AppColors.accentLight
                      : AppColors.dueTile,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  sale.saleType == SaleType.cash ? AppStrings.cashSale : AppStrings.dueSale,
                  style: TextStyle(
                    color: sale.saleType == SaleType.cash ? AppColors.success : AppColors.error,
                    fontWeight: FontWeight.w600,
                    fontSize: 13,
                  ),
                ),
              ),
              const Spacer(),
              Text(DateFormatter.toDisplayWithTime(sale.createdAt),
                  style: const TextStyle(color: AppColors.textSecondary, fontSize: 13)),
            ],
          ),
          if (sale.customerName != null) ...[
            const SizedBox(height: 12),
            Text('গ্রাহক: ${sale.customerName}',
                style: const TextStyle(fontWeight: FontWeight.w600)),
          ],
          const SizedBox(height: 16),
          // Items
          const Text('পণ্যসমূহ',
              style: TextStyle(fontWeight: FontWeight.w700, fontSize: 16)),
          const SizedBox(height: 8),
          ...sale.items.map((item) => Container(
                margin: const EdgeInsets.only(bottom: 8),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: AppColors.divider),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(item.productName,
                              style: const TextStyle(fontWeight: FontWeight.w600)),
                          Text(
                              '${CurrencyFormatter.format(item.unitPrice)} × ${item.quantity}',
                              style: const TextStyle(color: AppColors.textSecondary, fontSize: 13)),
                        ],
                      ),
                    ),
                    Text(CurrencyFormatter.format(item.subtotal),
                        style: const TextStyle(fontWeight: FontWeight.w700)),
                  ],
                ),
              )),
          const SizedBox(height: 16),
          // Totals
          _TotalRow(label: AppStrings.subtotal, value: sale.subtotal),
          if (sale.discount > 0)
            _TotalRow(label: AppStrings.discount, value: sale.discount, isNegative: true),
          _TotalRow(label: AppStrings.total, value: sale.total, isBold: true),
          _TotalRow(label: AppStrings.paid, value: sale.paid),
          if (sale.due > 0)
            _TotalRow(label: AppStrings.due, value: sale.due, isRed: true, isBold: true),
        ],
      ),
    );
  }
}

class _TotalRow extends StatelessWidget {
  final String label;
  final double value;
  final bool isBold;
  final bool isNegative;
  final bool isRed;

  const _TotalRow({
    required this.label,
    required this.value,
    this.isBold = false,
    this.isNegative = false,
    this.isRed = false,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label,
              style: TextStyle(
                  fontWeight: isBold ? FontWeight.w700 : FontWeight.normal,
                  fontSize: isBold ? 16 : 14,
                  color: AppColors.textSecondary)),
          Text(
            '${isNegative ? '-' : ''}${CurrencyFormatter.format(value)}',
            style: TextStyle(
              fontWeight: isBold ? FontWeight.w700 : FontWeight.w600,
              fontSize: isBold ? 16 : 14,
              color: isRed ? AppColors.error : AppColors.textPrimary,
            ),
          ),
        ],
      ),
    );
  }
}
