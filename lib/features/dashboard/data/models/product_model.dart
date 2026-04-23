import 'package:equatable/equatable.dart';

class ProductModel extends Equatable {
  final int id;
  final String name;
  final double price;
  final String imageUrl;
  final String category;

  const ProductModel({
    required this.id,
    required this.name,
    required this.price,
    required this.imageUrl,
    required this.category,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: (json['id'] as num).toInt(),
      name: json['name']?.toString() ?? '',
      price: (json['price'] as num).toDouble(),
      imageUrl: json['image_url']?.toString() ?? '',
      category: json['category']?.toString() ?? '',
    );
  }

  @override
  List<Object?> get props => [id, name, price, imageUrl, category];
}