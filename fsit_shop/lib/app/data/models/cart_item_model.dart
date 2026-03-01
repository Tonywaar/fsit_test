import 'product_model.dart';

class CartItemModel {
  final ProductModel product;
  int quantity;

  CartItemModel({required this.product, this.quantity = 1});

  double get lineTotal => ((product.price ?? 0) * quantity).toDouble();

  CartItemModel.fromJson(Map<String, dynamic> json)
    : product = ProductModel.fromJson(json['product'] as Map<String, dynamic>),
      quantity = json['quantity'] as int? ?? 1;

  Map<String, dynamic> toJson() => {'product': product.toJson(), 'quantity': quantity};
}