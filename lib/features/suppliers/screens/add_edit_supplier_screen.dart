import 'package:flutter/material.dart';
import '../../../core/constants/app_strings.dart';

class AddEditSupplierScreen extends StatelessWidget {
  const AddEditSupplierScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text(AppStrings.addSupplier)),
      body: const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.local_shipping_outlined, size: 64, color: Colors.grey),
            SizedBox(height: 16),
            Text(AppStrings.workInProgress, style: TextStyle(fontSize: 18, color: Colors.grey)),
            SizedBox(height: 8),
            Text('সরবরাহকারী যোগ/সম্পাদনা ফর্ম', style: TextStyle(color: Colors.grey)),
          ],
        ),
      ),
    );
  }
}
