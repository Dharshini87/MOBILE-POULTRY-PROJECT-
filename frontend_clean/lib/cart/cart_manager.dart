// lib/cart/cart_manager.dart
import '../models/product.dart';

class CartManager {
  static final CartManager _instance = CartManager._internal();
  factory CartManager() => _instance;
  CartManager._internal();

  final List<Product> _cart = [];
  final List<List<Product>> _purchaseHistory = [];

  List<Product> get cart => _cart;
  List<List<Product>> get purchaseHistory => _purchaseHistory;

  void addToCart(Product product) {
    // If same product (by name) exists, increase its quantity.
    for (final item in _cart) {
      if (item.name == product.name) {
        item.quantity += product.quantity;
        return;
      }
    }
    // Add a copy so original product objects used in Browse remain unchanged.
    _cart.add(product.copyWith());
  }

  void increaseQuantity(Product product) {
    product.quantity++;
  }

  void decreaseQuantity(Product product) {
    if (product.quantity > 1) {
      product.quantity--;
    } else {
      _cart.remove(product);
    }
  }

  void removeFromCart(Product product) {
    _cart.remove(product);
  }

  double get totalPrice {
    return _cart.fold(0.0, (sum, item) => sum + item.price * item.quantity);
  }

  void completePurchase() {
    if (_cart.isNotEmpty) {
      // store deep copies
      final copied = _cart.map((p) => p.copyWith()).toList();
      _purchaseHistory.add(copied);
      _cart.clear();
    }
  }

  void clearCart() => _cart.clear();
}
