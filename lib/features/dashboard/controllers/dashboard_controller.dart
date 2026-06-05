import 'package:get/get.dart';
import '../../../data/mock/mock_data.dart';
import '../../../data/models/product_model.dart';

class DashboardController extends GetxController {
  final RxDouble todaySales = 0.0.obs;
  final RxDouble todayProfit = 0.0.obs;
  final RxDouble pendingDues = 0.0.obs;
  final RxDouble inventoryValue = 0.0.obs;
  final RxList<ProductModel> lowStockProducts = <ProductModel>[].obs;
  final RxBool isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    loadDashboard();
  }

  void loadDashboard() {
    isLoading.value = true;
    todaySales.value = MockData.todaySales;
    todayProfit.value = MockData.todayProfit;
    pendingDues.value = MockData.totalPendingDues;
    inventoryValue.value = MockData.totalInventoryValue;
    lowStockProducts.assignAll(MockData.lowStockProducts);
    isLoading.value = false;
  }
}
