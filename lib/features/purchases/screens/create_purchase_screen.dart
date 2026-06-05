import 'package:flutter/material.dart';
import '../../../core/constants/app_strings.dart';

class CreatePurchaseScreen extends StatelessWidget {
  const CreatePurchaseScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text(AppStrings.createPurchase)),
      body: const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.shopping_cart_outlined, size: 64, color: Colors.grey),
            SizedBox(height: 16),
            Text(AppStrings.workInProgress, style: TextStyle(fontSize: 18, color: Colors.grey)),
            SizedBox(height: 8),
            Text('ক্রয় তৈরির ফর্ম', style: TextStyle(color: Colors.grey)),
          ],
        ),
      ),
    );
  }
}
