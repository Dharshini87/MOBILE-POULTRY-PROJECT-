import 'package:flutter/material.dart';

class PurchaseHistoryPage extends StatelessWidget {
  const PurchaseHistoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Mock purchase history
    final List<Map<String, dynamic>> purchases = [
      {"item": "Chicken Feed", "amount": 500, "date": "2025-08-10"},
      {"item": "Medicine Pack", "amount": 300, "date": "2025-08-15"},
      {"item": "Vaccination Service", "amount": 700, "date": "2025-08-20"},
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text("Purchase History"),
        backgroundColor: Colors.blue,
      ),
      body: ListView.builder(
        itemCount: purchases.length,
        itemBuilder: (context, index) {
          final purchase = purchases[index];
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            child: ListTile(
              leading: const Icon(Icons.shopping_bag, color: Colors.blue),
              title: Text(purchase["item"]),
              subtitle: Text("Date: ${purchase['date']}"),
              trailing: Text("₹${purchase['amount']}",
                  style: const TextStyle(fontWeight: FontWeight.bold)),
            ),
          );
        },
      ),
    );
  }
}
