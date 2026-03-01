import 'package:fsit_shop/app/data/models/product_model.dart';
import 'package:fsit_shop/app/modules/home/controllers/home_controller.dart';
import 'package:fsit_shop/export.dart';

class AddProductController extends GetxController {
  final DataService _dataService = injector<DataService>();

  final RxList<String> categories = <String>[].obs;
  final Rx<String?> selectedCategory = Rx<String?>(null);
  final RxBool submitLoading = false.obs;

  @override
  void onInit() {
    categories.value = Get.find<HomeController>().categories;
    super.onInit();
  }

  void setCategory(String? cat) => selectedCategory.value = cat;

  Future<bool> submitProduct({
    required String title,
    required num price,
    required String description,
    required String category,
    required String image,
  }) async {
    submitLoading.value = true;
    final res = await _dataService.postData<ProductModel>(
      endPoint: DataConsts.productsAPI,
      data: {
        'title': title,
        'price': price,
        'description': description,
        'category': category,
        'image': image.isNotEmpty ? image : 'https://via.placeholder.com/300',
      },
      fromJson: (j) => ProductModel.fromJson(j as Map<String, dynamic>),
    );
    submitLoading.value = false;
    if (res is DataSuccess<ProductModel>) {
      return true;
    }
    return false;
  }
}