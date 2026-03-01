import 'package:fsit_shop/app/data/models/product_model.dart';
import 'package:fsit_shop/app/modules/cart/controllers/cart_controller.dart';
import 'package:fsit_shop/app/modules/navigation/controllers/navigation_controller.dart';
import 'package:fsit_shop/export.dart';

class ProductDetailsController extends GetxController {
  final DataService _dataService = injector<DataService>();

  final Rx<DataState<ProductModel>?> productState = Rx<DataState<ProductModel>?>(null);
  final RxInt quantity = 1.obs;

  int get productId {
    final args = Get.arguments;
    if (args == null) return 0;
    if (args is int) return args;
    return int.tryParse(args.toString()) ?? 0;
  }

  @override
  void onReady() {
    loadProduct();
    super.onReady();
  }

  Future<void> loadProduct() async {
    if (productId <= 0) {
      productState.value = null;
      return;
    }
    productState.value = null;
    final res = await _dataService.getData<ProductModel>(
      endPoint: '${DataConsts.productsAPI}/$productId',
      fromJson: (j) => ProductModel.fromJson(j as Map<String, dynamic>),
    );
    productState.value = res;
  }

  void incrementQuantity() => quantity.value++;

  void decrementQuantity() {
    if (quantity.value > 1) quantity.value--;
  }

  void addToCartAndGo(ProductModel product) {
    Get.find<CartController>().addProduct(product, quantity: quantity.value);
    Get.back();
    if (Get.isRegistered<NavigationController>()) {
      Get.find<NavigationController>().changeTab(1);
    } else {
      Get.toNamed(Routes.CART);
    }
  }
}