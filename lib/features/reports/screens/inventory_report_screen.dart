import 'package:flutter/material.dart';
import '../../../core/constants/app_strings.dart';

class InventoryReportScreen extends StatelessWidget {
  const InventoryReportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text(AppStrings.inventoryReport)),
      body: const Center(
        child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
          Icon(Icons.inventory_2_outlined, size: 64, color: Colors.grey),
          SizedBox(height: 16),
          Text(AppStrings.workInProgress, style: TextStyle(fontSize: 18, color: Colors.grey)),
          SizedBox(height: 8),
          Text('ইনভেন্টরি রিপোর্ট', style: TextStyle(color: Colors.grey)),
        ]),
      ),
    );
  }
}
