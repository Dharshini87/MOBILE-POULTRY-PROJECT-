// lib/cart/cart_page.dart
import 'package:flutter/material.dart';
import '../cart/cart_manager.dart';
import '../models/product.dart';
import '../screens/user/purchase_history_page.dart';

class CartPage extends StatefulWidget {
  const CartPage({Key? key}) : super(key: key);

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  final CartManager _cartManager = CartManager();

  @override
  Widget build(BuildContext context) {
    final cart = _cartManager.cart;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Your Cart"),
        actions: [
          IconButton(
            icon: const Icon(Icons.history),
            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const PurchaseHistoryPage())),
          )
        ],
      ),
      body: cart.isEmpty
          ? const Center(child: Text("Your cart is empty", style: TextStyle(fontSize: 18)))
          : Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    itemCount: cart.length,
                    itemBuilder: (context, i) {
                      final Product p = cart[i];
                      return Card(
                        margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                        child: ListTile(
                          leading: ClipRRect(
                            borderRadius: BorderRadius.circular(6),
                            child: Image.asset(p.image, width: 56, height: 56, fit: BoxFit.cover,
                                errorBuilder: (_, __, ___) => Container(color: Colors.grey[200], width: 56, height: 56)),
                          ),
                          title: Text(p.name),
                          subtitle: Text("₹${p.price.toStringAsFixed(0)}"),
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              IconButton(
                                icon: const Icon(Icons.remove_circle, color: Colors.red),
                                onPressed: () {
                                  setState(() {
                                    _cartManager.decreaseQuantity(p);
                                  });
                                },
                              ),
                              Text(p.quantity.toString(), style: const TextStyle(fontWeight: FontWeight.bold)),
                              IconButton(
                                icon: const Icon(Icons.add_circle, color: Colors.green),
                                onPressed: () {
                                  setState(() {
                                    _cartManager.increaseQuantity(p);
                                  });
                                },
                              ),
                              IconButton(
                                icon: const Icon(Icons.delete_outline, color: Colors.black54),
                                onPressed: () {
                                  setState(() {
                                    _cartManager.removeFromCart(p);
                                  });
                                },
                              )
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
                Container(
                  padding: const EdgeInsets.all(16),
                  color: Colors.white,
                  child: Column(
                    children: [
                      Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                        const Text("Total:", style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
                        Text("₹${_cartManager.totalPrice.toStringAsFixed(0)}", style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.green)),
                      ]),
                      const SizedBox(height: 12),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(backgroundColor: Colors.deepPurple, padding: const EdgeInsets.all(14)),
                          onPressed: () {
                            // Simulate purchase completion
                            setState(() {
                              _cartManager.completePurchase();
                            });
                            ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Purchase completed")));
                            // Optionally, open purchase history
                            Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const PurchaseHistoryPage()));
                          },
                          child: const Text("Proceed to Pay", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                        ),
                      )
                    ],
                  ),
                )
              ],
            ),
    );
  }
}
