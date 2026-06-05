import 'package:get/get.dart';
import '../../../data/mock/mock_data.dart';
import '../../../data/models/supplier_model.dart';

class SuppliersController extends GetxController {
  final RxList<SupplierModel> suppliers = <SupplierModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    suppliers.assignAll(MockData.suppliers);
  }

  double get totalOutstanding =>
      suppliers.fold(0.0, (sum, s) => sum + s.outstandingBalance);
}
