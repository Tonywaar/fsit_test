import 'dart:convert';

import 'package:fsit_shop/app/data/models/cart_model.dart';
import 'package:fsit_shop/export.dart';

class CartService extends GetxService {
  static CartService get instance => Get.find<CartService>();

  int get itemsCount => cart?.products?.length ?? 0;

  CartModel? get cart {
    String? userData = cache.read(CacheHelper.cart);
    if (userData == null) return null;
    return CartModel.fromJson(jsonDecode(userData));
  }

  //
  void setCartData({CartModel? cart}) {
    if (null != cart) cache.write(CacheHelper.cart, jsonEncode(cart.toJson()));
  }

  //
  void clearCartData() {
    cache.remove(CacheHelper.cart);
  }
}