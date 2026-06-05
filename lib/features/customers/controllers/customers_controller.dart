import 'package:get/get.dart';
import '../../../data/mock/mock_data.dart';
import '../../../data/models/customer_model.dart';

class CustomersController extends GetxController {
  final RxList<CustomerModel> customers = <CustomerModel>[].obs;
  final RxList<CustomerModel> filteredCustomers = <CustomerModel>[].obs;
  final RxString searchQuery = ''.obs;

  @override
  void onInit() {
    super.onInit();
    loadCustomers();
  }

  void loadCustomers() {
    customers.assignAll(MockData.customers);
    filteredCustomers.assignAll(MockData.customers);
  }

  void search(String query) {
    searchQuery.value = query;
    if (query.isEmpty) {
      filteredCustomers.assignAll(customers);
    } else {
      filteredCustomers.assignAll(customers
          .where((c) =>
              c.name.toLowerCase().contains(query.toLowerCase()) ||
              c.mobile.contains(query))
          .toList());
    }
  }

  double get totalDues => customers.fold(0.0, (sum, c) => sum + c.totalDue);
}
