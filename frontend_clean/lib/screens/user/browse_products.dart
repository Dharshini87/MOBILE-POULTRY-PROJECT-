// paste into your file (e.g. in all_dashboards.dart or lib/screens/user/browse_products.dart)
import 'package:flutter/material.dart';

class BrowseProductsPage extends StatefulWidget {
  const BrowseProductsPage({Key? key}) : super(key: key);

  @override
  State<BrowseProductsPage> createState() => _BrowseProductsPageState();
}

class _BrowseProductsPageState extends State<BrowseProductsPage> {
  // Sample Products (price as int)
  final List<Map<String, dynamic>> products = [
    {"name": "Broiler Chicken", "price": 200, "icon": Icons.set_meal},
    {"name": "Country Chicken", "price": 300, "icon": Icons.egg},
    {"name": "Duck Eggs (6 pack)", "price": 120, "icon": Icons.egg_alt},
    {"name": "Quail Meat", "price": 250, "icon": Icons.restaurant},
  ];

  // Cart storage: {productName: quantity}
  final Map<String, int> cart = {};

  int get totalItems => cart.values.fold(0, (previous, qty) => previous + qty);

  // ---------- FIXED totalPrice getter ----------
  int get totalPrice {
    int total = 0;
    for (final entry in cart.entries) {
      // find product by name
      final product = products.firstWhere((p) => p['name'] == entry.key);
      // make sure price is treated as int (cast)
      final int price = product['price'] as int;
      total += price * entry.value; // <-- correct variable name 'total'
    }
    return total;
  }
  // ---------------------------------------------

  void addToCart(String name) {
    setState(() {
      cart[name] = (cart[name] ?? 0) + 1;
    });
  }

  void removeFromCart(String name) {
    setState(() {
      if (cart[name] != null && cart[name]! > 0) {
        cart[name] = cart[name]! - 1;
        if (cart[name] == 0) cart.remove(name);
      }
    });
  }

  void proceedToPayment() {
    if (cart.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Your cart is empty!")),
      );
      return;
    }
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => PaymentPage(total: totalPrice),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Browse Products"),
        backgroundColor: Colors.deepPurple,
        actions: [
          Stack(
            children: [
              IconButton(
                icon: const Icon(Icons.shopping_cart),
                onPressed: proceedToPayment,
              ),
              if (totalItems > 0)
                Positioned(
                  right: 6,
                  top: 6,
                  child: Container(
                    padding: const EdgeInsets.all(5),
                    decoration: BoxDecoration(
                      color: Colors.red,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      "$totalItems",
                      style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 12),
                    ),
                  ),
                )
            ],
          )
        ],
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: products.length,
        itemBuilder: (context, index) {
          final product = products[index];
          final qty = cart[product["name"]] ?? 0;

          return Card(
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            margin: const EdgeInsets.symmetric(vertical: 10),
            elevation: 4,
            child: ListTile(
              contentPadding:
                  const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
              leading: CircleAvatar(
                radius: 28,
                backgroundColor: Colors.deepPurple.shade100,
                child: Icon(product["icon"], color: Colors.deepPurple, size: 30),
              ),
              title: Text(
                product["name"],
                style:
                    const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
              ),
              subtitle: Text(
                "₹${product["price"]}",
                style: const TextStyle(
                    fontSize: 16, fontWeight: FontWeight.w500, color: Colors.black87),
              ),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (qty > 0)
                    IconButton(
                      icon: const Icon(Icons.remove_circle, color: Colors.red, size: 28),
                      onPressed: () => removeFromCart(product["name"]),
                    ),
                  if (qty > 0)
                    Text(
                      "$qty",
                      style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                  IconButton(
                    icon: const Icon(Icons.add_circle, color: Colors.green, size: 28),
                    onPressed: () => addToCart(product["name"]),
                  ),
                ],
              ),
            ),
          );
        },
      ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(16),
        decoration: const BoxDecoration(
          color: Colors.white,
          boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 4, offset: Offset(0, -2))],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text("Total: ₹$totalPrice", style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            ElevatedButton(
              onPressed: proceedToPayment,
              style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepPurple,
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
              child: const Text("Proceed to Payment", style: TextStyle(fontSize: 16, color: Colors.white)),
            )
          ],
        ),
      ),
    );
  }
}

// Payment page as before
class PaymentPage extends StatelessWidget {
  final int total;
  const PaymentPage({super.key, required this.total});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Payment"), backgroundColor: Colors.deepPurple),
      body: Center(
        child: Card(
          margin: const EdgeInsets.all(20),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          elevation: 6,
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(mainAxisSize: MainAxisSize.min, children: [
              const Icon(Icons.payment, size: 60, color: Colors.deepPurple),
              const SizedBox(height: 16),
              Text("Total to Pay: ₹$total", style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              const SizedBox(height: 20),
              ElevatedButton.icon(
                icon: const Icon(Icons.check_circle, color: Colors.white),
                label: const Text("Pay Now", style: TextStyle(fontSize: 18, color: Colors.white)),
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Payment Successful!")));
                  Navigator.pop(context);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 14),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
              )
            ]),
          ),
        ),
      ),
    );
  }
}
