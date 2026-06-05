import 'package:get/get.dart';
import '../../../data/mock/mock_data.dart';

class ReportsController extends GetxController {
  final RxDouble totalSales = 0.0.obs;
  final RxDouble totalProfit = 0.0.obs;
  final RxDouble totalDues = 0.0.obs;
  final RxDouble totalExpenses = 0.0.obs;

  @override
  void onInit() {
    super.onInit();
    loadReports();
  }

  void loadReports() {
    totalSales.value = MockData.sales.fold(0.0, (sum, s) => sum + s.total);
    totalProfit.value = totalSales.value * 0.3;
    totalDues.value = MockData.totalPendingDues;
    totalExpenses.value = MockData.expenses.fold(0.0, (sum, e) => sum + e.amount);
  }
}
