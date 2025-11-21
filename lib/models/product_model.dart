// lib/models/product_model.dart
class ProductModel {
  final int id;
  final String name;
  final String image; // URL
  final int price;
  final String? description;

  ProductModel({
    required this.id,
    required this.name,
    required this.image,
    required this.price,
    this.description,
  });
}
