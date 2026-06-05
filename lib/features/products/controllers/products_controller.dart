import 'package:get/get.dart';
import '../../../data/mock/mock_data.dart';
import '../../../data/models/product_model.dart';
import '../../../data/models/category_model.dart';

class ProductsController extends GetxController {
  final RxList<ProductModel> products = <ProductModel>[].obs;
  final RxList<ProductModel> filteredProducts = <ProductModel>[].obs;
  final RxList<CategoryModel> categories = <CategoryModel>[].obs;
  final RxString searchQuery = ''.obs;
  final RxString selectedCategory = ''.obs;
  final RxBool isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    loadProducts();
  }

  void loadProducts() {
    products.assignAll(MockData.products);
    categories.assignAll(MockData.categories);
    filteredProducts.assignAll(MockData.products);
  }

  void search(String query) {
    searchQuery.value = query;
    _applyFilters();
  }

  void filterByCategory(String categoryId) {
    selectedCategory.value = categoryId;
    _applyFilters();
  }

  void _applyFilters() {
    var result = products.toList();
    if (searchQuery.value.isNotEmpty) {
      result = result
          .where((p) =>
              p.name.toLowerCase().contains(searchQuery.value.toLowerCase()) ||
              p.sku.toLowerCase().contains(searchQuery.value.toLowerCase()))
          .toList();
    }
    if (selectedCategory.value.isNotEmpty) {
      result = result.where((p) => p.categoryId == selectedCategory.value).toList();
    }
    filteredProducts.assignAll(result);
  }
}
