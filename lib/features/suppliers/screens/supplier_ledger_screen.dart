import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_strings.dart';
import '../../../data/models/supplier_model.dart';

class SupplierLedgerScreen extends StatelessWidget {
  const SupplierLedgerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final SupplierModel? supplier = Get.arguments as SupplierModel?;
    return Scaffold(
      appBar: AppBar(title: Text(supplier != null
          ? '${supplier.name} - ${AppStrings.supplierLedger}'
          : AppStrings.supplierLedger)),
      body: const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.list_alt_outlined, size: 64, color: Colors.grey),
            SizedBox(height: 16),
            Text(AppStrings.workInProgress, style: TextStyle(fontSize: 18, color: Colors.grey)),
            SizedBox(height: 8),
            Text('সরবরাহকারীর লেনদেনের ইতিহাস', style: TextStyle(color: Colors.grey)),
          ],
        ),
      ),
    );
  }
}
