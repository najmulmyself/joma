import 'package:get/get.dart';
import '../../../data/mock/mock_data.dart';
import '../../../data/models/sale_model.dart';

class SalesController extends GetxController {
  final RxList<SaleModel> sales = <SaleModel>[].obs;
  final RxList<SaleModel> filteredSales = <SaleModel>[].obs;
  final RxString selectedFilter = 'today'.obs;
  final RxBool isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    loadSales();
  }

  void loadSales() {
    sales.assignAll(MockData.sales);
    filteredSales.assignAll(MockData.sales);
  }

  void setFilter(String filter) {
    selectedFilter.value = filter;
    // filtering logic will be added during UI phase
    filteredSales.assignAll(sales);
  }

  double get totalSalesAmount =>
      filteredSales.fold(0.0, (sum, s) => sum + s.total);
}
