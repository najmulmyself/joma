import 'package:flutter/material.dart';
import '../../../core/constants/app_strings.dart';

class DueReportScreen extends StatelessWidget {
  const DueReportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text(AppStrings.dueReport)),
      body: const Center(
        child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
          Icon(Icons.account_balance_wallet_outlined, size: 64, color: Colors.grey),
          SizedBox(height: 16),
          Text(AppStrings.workInProgress, style: TextStyle(fontSize: 18, color: Colors.grey)),
          SizedBox(height: 8),
          Text('বাকি রিপোর্ট — গ্রাহক ও সরবরাহকারী', style: TextStyle(color: Colors.grey)),
        ]),
      ),
    );
  }
}
