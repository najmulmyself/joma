import 'package:get/get.dart';
import '../../../data/mock/mock_data.dart';
import '../../../data/models/expense_model.dart';

class ExpensesController extends GetxController {
  final RxList<ExpenseModel> expenses = <ExpenseModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    expenses.assignAll(MockData.expenses);
  }

  double get totalExpenses => expenses.fold(0.0, (sum, e) => sum + e.amount);
}
