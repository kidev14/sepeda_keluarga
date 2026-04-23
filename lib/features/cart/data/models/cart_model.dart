import 'package:equatable/equatable.dart';

import '../../../dashboard/data/models/product_model.dart';


class CartItemModel extends Equatable {
  final int id;
  final int productId;
  final int quantity;
  final ProductModel? product;

  const CartItemModel({
    required this.id,
    required this.productId,
    required this.quantity,
    this.product,
  });

  factory CartItemModel.fromJson(Map<String, dynamic> json) {
    final dynamic rawId = json['id'] ?? json['ID'] ?? 0;
    
    return CartItemModel(
      id: (rawId is num) ? rawId.toInt() : int.tryParse(rawId.toString()) ?? 0,
      productId: (json['product_id'] as num?)?.toInt() ?? 0,
      quantity: (json['quantity'] as num?)?.toInt() ?? 0,
      product: json['product'] != null 
          ? ProductModel.fromJson(json['product']) 
          : null,
    );
  }

  @override
  List<Object?> get props => [id, productId, quantity, product];
}

class CartResponseModel extends Equatable {
  final List<CartItemModel> items;
  final int totalItems;
  final double totalPrice;

  const CartResponseModel({
    required this.items,
    required this.totalItems,
    required this.totalPrice,
  });

  factory CartResponseModel.fromJson(Map<String, dynamic> json) {
    return CartResponseModel(
      items: (json['items'] as List<dynamic>?)
              ?.map((e) => CartItemModel.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
      totalItems: (json['total_items'] as num?)?.toInt() ?? 0,
      totalPrice: (json['total_price'] as num?)?.toDouble() ?? 0.0,
    );
  }

  @override
  List<Object?> get props => [items, totalItems, totalPrice];
}
