// lib/shop/product.dart
class Product {
  final int id;
  final String name;
  final num price;
  final String detail;
  final String? imageUrl;

  Product({
    required this.id,
    required this.name,
    required this.price,
    required this.detail,
    this.imageUrl,
  });

  factory Product.fromJson(Map<String, dynamic> json) => Product(
        id: json['id'] as int,
        name: json['name'] as String,
        price: json['price'] as num,
        detail: json['detail'] as String,
        imageUrl: json['imageUrl'] as String?,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'price': price,
        'detail': detail,
        'imageUrl': imageUrl,
      };
}
