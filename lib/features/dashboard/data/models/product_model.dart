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
    // Backend Golang sering mengirim 'ID' huruf besar jika tag json tidak ada
    final dynamic rawId = json['id'] ?? json['ID'] ?? 0;
    
    return ProductModel(
      id: (rawId is num) ? rawId.toInt() : int.tryParse(rawId.toString()) ?? 0,
      name: json['name']?.toString() ?? '',
      price: (json['price'] as num?)?.toDouble() ?? 0.0,
      imageUrl: json['image_url']?.toString() ?? json['imageUrl']?.toString() ?? '',
      category: json['category']?.toString() ?? '',
    );
  }

  @override
  List<Object?> get props => [id, name, price, imageUrl, category];
}