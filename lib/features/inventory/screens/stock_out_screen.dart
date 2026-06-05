import 'package:flutter/material.dart';
import '../../../core/constants/app_strings.dart';

class StockOutScreen extends StatelessWidget {
  const StockOutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text(AppStrings.stockOut)),
      body: const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.indeterminate_check_box_outlined, size: 64, color: Colors.grey),
            SizedBox(height: 16),
            Text(AppStrings.workInProgress, style: TextStyle(fontSize: 18, color: Colors.grey)),
            SizedBox(height: 8),
            Text('স্টক আউট ফর্ম', style: TextStyle(color: Colors.grey)),
          ],
        ),
      ),
    );
  }
}
