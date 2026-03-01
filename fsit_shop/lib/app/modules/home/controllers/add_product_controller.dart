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

  @override
  void onReady() {
    categories.removeWhere((element) => element == "All");
    super.onReady();
  }

  void setCategory(String? cat) => selectedCategory.value = cat;

  /// Returns (success, errorMessage). On success errorMessage is null.
  Future<(bool, String?)> submitProduct({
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
      return (true, null);
    }
    if (res is DataFailed<ProductModel> && res.error != null) {
      final data = res.error!.data;
      String msg = 'Unknown error';
      if (data is Map && data['message'] != null) {
        msg = data['message'].toString();
      } else if (data != null) {
        msg = data.toString();
      }
      return (false, msg);
    }
    return (false, TStrings.productAddFailed.tr);
  }
}