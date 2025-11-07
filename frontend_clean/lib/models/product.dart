// lib/models/product.dart
class Product {
  String name;
  String image;
  double price;
  int quantity;

  Product({
    required this.name,
    required this.image,
    required this.price,
    this.quantity = 1,
  });

  // helper - create a copy
  Product copyWith({int? quantity}) {
    return Product(
      name: name,
      image: image,
      price: price,
      quantity: quantity ?? this.quantity,
    );
  }
}
