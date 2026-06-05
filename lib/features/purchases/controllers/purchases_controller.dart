import 'package:get/get.dart';
import '../../../data/mock/mock_data.dart';
import '../../../data/models/purchase_model.dart';

class PurchasesController extends GetxController {
  final RxList<PurchaseModel> purchases = <PurchaseModel>[].obs;
  final RxBool isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    loadPurchases();
  }

  void loadPurchases() {
    purchases.assignAll(MockData.purchases);
  }

  double get totalPurchaseAmount =>
      purchases.fold(0.0, (sum, p) => sum + p.total);
}
