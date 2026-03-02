import 'package:fsit_shop/app/data/models/cart_item_model.dart';
import 'package:fsit_shop/app/data/models/cart_model.dart';
import 'package:fsit_shop/app/data/models/product_model.dart';
import 'package:fsit_shop/export.dart';

class CartController extends GetxController {
  final CartService _cartService = CartService.instance;
  final DataService _dataService = injector<DataService>();

  final Rx<CartModel> cart = CartModel().obs;
  final RxBool checkoutLoading = false.obs;

  List<CartItemModel> get items => cart.value.items;

  int get itemsCount => cart.value.itemsCount;

  double get subtotal => cart.value.subtotal;

  @override
  void onInit() {
    loadCart();
    super.onInit();
  }

  void loadCart() {
    final saved = _cartService.cart;
    if (saved != null) {
      cart.value = saved;
    } else {
      cart.value = CartModel();
    }
  }

  void _persistCart() {
    _cartService.setCartData(cart: cart.value);
  }

  void addProduct(ProductModel product, {int quantity = 1}) {
    final list = List<CartItemModel>.from(cart.value.items);
    final idx = list.indexWhere((e) => e.product.id == product.id);
    if (idx >= 0) {
      list[idx].quantity += quantity;
    } else {
      list.add(CartItemModel(product: product, quantity: quantity));
    }
    cart.value = CartModel(items: list);
    _persistCart();
  }

  void removeProduct(int productId) {
    cart.value = CartModel(items: cart.value.items.where((e) => e.product.id != productId).toList());
    _persistCart();
  }

  void updateQuantity(int productId, int quantity) {
    if (quantity <= 0) {
      removeProduct(productId);
      return;
    }
    final list = List<CartItemModel>.from(cart.value.items);
    final idx = list.indexWhere((e) => e.product.id == productId);
    if (idx >= 0) {
      list[idx].quantity = quantity;
      cart.value = CartModel(items: list);
      _persistCart();
    }
  }

  void clearCart() {
    cart.value = CartModel();
    _cartService.clearCartData();
  }

  Future<(bool success, String? errorMessage)> submitCart() async {
    if (cart.value.items.isEmpty) {
      return (false, 'السلة فارغة');
    }
    checkoutLoading.value = true;
    final List<Map<String, dynamic>> products = [];
    for (final item in cart.value.items) {
      final p = {
        'id': item.product.id,
        'title': item.product.title,
        'price': item.product.price,
        'description': item.product.description,
        'category': item.product.category,
        'image': item.product.image ?? '',
      };
      for (var i = 0; i < item.quantity; i++) {
        products.add(Map<String, dynamic>.from(p));
      }
    }
    final body = {'id': 0, 'userId': 0, 'products': products};
    final res = await _dataService.postData<Map<String, dynamic>>(
      endPoint: DataConsts.cartsAPI,
      data: body,
      fromJson: (j) => j as Map<String, dynamic>,
    );
    checkoutLoading.value = false;
    if (res is DataSuccess<Map<String, dynamic>>) {
      return (true, null);
    }
    if (res is DataFailed<Map<String, dynamic>> && res.error != null) {
      final data = res.error!.data;
      String msg = 'فشل إتمام الطلب';
      if (data is Map && data['message'] != null) {
        msg = data['message'].toString();
      } else if (data != null) {
        msg = data.toString();
      }
      return (false, msg);
    }
    return (false, 'فشل إتمام الطلب');
  }
}