import 'package:flutter/material.dart';
import '../../../core/constants/app_strings.dart';

class AddEditProductScreen extends StatelessWidget {
  const AddEditProductScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // isEdit logic will be added when route arguments are wired in the UI phase
    return Scaffold(
      appBar: AppBar(title: const Text(AppStrings.addProduct)),
      body: const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.inventory_2_outlined, size: 64, color: Colors.grey),
            SizedBox(height: 16),
            Text(AppStrings.workInProgress, style: TextStyle(fontSize: 18, color: Colors.grey)),
            SizedBox(height: 8),
            Text('পণ্য যোগ/সম্পাদনা ফর্ম', style: TextStyle(color: Colors.grey)),
          ],
        ),
      ),
    );
  }
}
