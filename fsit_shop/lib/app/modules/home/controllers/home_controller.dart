import 'package:fsit_shop/app/data/models/product_model.dart';
import 'package:fsit_shop/export.dart';
import 'package:get/get.dart';

class HomeController extends GetxController {
  final DataService _dataService = injector<DataService>();

  final RxList<ProductModel> products = <ProductModel>[].obs;
  final RxList<String> categories = <String>['All'].obs;
  final Rx<String> selectedCategory = 'All'.obs;
  final Rx<String> searchQuery = ''.obs;
  final RxBool productsLoading = false.obs;
  final RxBool categoriesLoading = false.obs;

  List<ProductModel> get filteredProducts {
    var list = products.toList();
    if (selectedCategory.value != 'All') {
      list = list.where((p) => p.category?.toLowerCase() == selectedCategory.value.toLowerCase()).toList();
    }
    final q = searchQuery.value.trim().toLowerCase();
    if (q.isEmpty) return list;
    return list.where((p) {
      final title = (p.title ?? '').toLowerCase();
      final desc = (p.description ?? '').toLowerCase();
      final cat = (p.category ?? '').toLowerCase();
      return title.contains(q) || desc.contains(q) || cat.contains(q);
    }).toList();
  }

  void setSearchQuery(String value) => searchQuery.value = value;

  @override
  void onInit() {
    loadProducts();
    super.onInit();
  }

  Future<void> loadProducts() async {
    productsLoading.value = true;
    categoriesLoading.value = true;
    final res = await _dataService.getData<List<ProductModel>>(
      endPoint: DataConsts.productsAPI,
      fromJson: (data) => (data as List<dynamic>).map((e) => ProductModel.fromJson(e)).toList(),
    );
    productsLoading.value = false;
    categoriesLoading.value = false;

    if (res is DataSuccess<List<ProductModel>> && res.data != null) {
      products.assignAll(res.data!);

      // لفة على المنتجات وتجميع التصنيفات الفريدة منها
      final Set<String> catSet = {};
      for (final p in products) {
        final c = p.category?.trim();
        if (c != null && c.isNotEmpty) catSet.add(c);
      }
      final catList = catSet.toList()..sort();
      categories.assignAll(['All', ...catList]);
    }
  }

  void selectCategory(String category) {
    selectedCategory.value = category;
  }

  void openProductDetails(ProductModel product) {
    Get.toNamed(Routes.PRODUCT_DETAILS, arguments: product.id);
  }
}