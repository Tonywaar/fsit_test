import 'package:fsit_shop/app/data/models/cart_item_model.dart';
import 'package:fsit_shop/app/data/models/cart_model.dart';
import 'package:fsit_shop/app/data/models/product_model.dart';
import 'package:fsit_shop/export.dart';

class CartController extends GetxController {
  final CartService _cartService = CartService.instance;

  final Rx<CartModel> cart = CartModel().obs;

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
}