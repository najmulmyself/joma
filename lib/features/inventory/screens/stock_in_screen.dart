import 'package:flutter/material.dart';
import '../../../core/constants/app_strings.dart';

class StockInScreen extends StatelessWidget {
  const StockInScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text(AppStrings.stockIn)),
      body: const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.add_box_outlined, size: 64, color: Colors.grey),
            SizedBox(height: 16),
            Text(AppStrings.workInProgress, style: TextStyle(fontSize: 18, color: Colors.grey)),
            SizedBox(height: 8),
            Text('স্টক ইন ফর্ম', style: TextStyle(color: Colors.grey)),
          ],
        ),
      ),
    );
  }
}
