import 'package:get/get.dart';
import '../../../data/mock/mock_data.dart';
import '../../../data/models/inventory_log_model.dart';
import '../../../data/models/product_model.dart';

class InventoryController extends GetxController {
  final RxList<ProductModel> products = <ProductModel>[].obs;
  final RxList<InventoryLogModel> logs = <InventoryLogModel>[].obs;
  final RxBool isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    loadInventory();
  }

  void loadInventory() {
    products.assignAll(MockData.products);
    logs.assignAll(MockData.inventoryLogs);
  }
}
