import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_strings.dart';
import '../../../data/models/customer_model.dart';

class CustomerLedgerScreen extends StatelessWidget {
  const CustomerLedgerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final CustomerModel? customer = Get.arguments as CustomerModel?;
    return Scaffold(
      appBar: AppBar(title: Text(customer != null
          ? '${customer.name} - ${AppStrings.customerLedger}'
          : AppStrings.customerLedger)),
      body: const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.list_alt_outlined, size: 64, color: Colors.grey),
            SizedBox(height: 16),
            Text(AppStrings.workInProgress, style: TextStyle(fontSize: 18, color: Colors.grey)),
            SizedBox(height: 8),
            Text('গ্রাহকের লেনদেনের ইতিহাস', style: TextStyle(color: Colors.grey)),
          ],
        ),
      ),
    );
  }
}
