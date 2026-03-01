import 'cart_item_model.dart';

class CartModel {
  int? id;
  int? userId;
  List<CartItemModel> items;

  CartModel({List<CartItemModel>? items}) : items = items ?? <CartItemModel>[];

  int get itemsCount => items.fold<int>(0, (sum, e) => sum + e.quantity);

  double get subtotal => items.fold<double>(0, (sum, e) => sum + e.lineTotal);

  CartModel.fromJson(Map<String, dynamic> json) : items = [] {
    if (json['items'] != null) {
      for (final v in json['items'] as List) {
        items.add(CartItemModel.fromJson(v as Map<String, dynamic>));
      }
    }
  }

  Map<String, dynamic> toJson() {
    return {'items': items.map((v) => v.toJson()).toList()};
  }
}