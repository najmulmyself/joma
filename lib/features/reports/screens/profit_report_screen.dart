import 'package:flutter/material.dart';
import '../../../core/constants/app_strings.dart';

class ProfitReportScreen extends StatelessWidget {
  const ProfitReportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text(AppStrings.profitReport)),
      body: const Center(
        child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
          Icon(Icons.trending_up, size: 64, color: Colors.grey),
          SizedBox(height: 16),
          Text(AppStrings.workInProgress, style: TextStyle(fontSize: 18, color: Colors.grey)),
          SizedBox(height: 8),
          Text('লাভ = বিক্রয় - ক্রয়মূল্য - খরচ', style: TextStyle(color: Colors.grey)),
        ]),
      ),
    );
  }
}
