import 'package:flutter/material.dart';
import '../../../core/constants/app_strings.dart';

class SalesReportScreen extends StatelessWidget {
  const SalesReportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text(AppStrings.salesReport)),
      body: const Center(
        child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
          Icon(Icons.bar_chart, size: 64, color: Colors.grey),
          SizedBox(height: 16),
          Text(AppStrings.workInProgress, style: TextStyle(fontSize: 18, color: Colors.grey)),
          SizedBox(height: 8),
          Text('বিক্রয় রিপোর্ট চার্ট ও বিস্তারিত', style: TextStyle(color: Colors.grey)),
        ]),
      ),
    );
  }
}
