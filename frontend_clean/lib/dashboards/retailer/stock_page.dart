import 'package:flutter/material.dart';

class StockPage extends StatelessWidget {
  const StockPage({super.key});

  final List<Map<String, dynamic>> stockItems = const [
    {"name": "Chicken 🐓", "quantity": "50 kg", "price": "₹200/kg"},
    {"name": "Eggs 🥚", "quantity": "300 dozen", "price": "₹120/dozen"},
    {"name": "Feed Bags 🌾", "quantity": "100 bags", "price": "₹800/bag"},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: const Text("Available Stock"),
        backgroundColor: const Color(0xFF075E54),
      ),
      body: ListView.builder(
        itemCount: stockItems.length,
        padding: const EdgeInsets.all(14),
        itemBuilder: (context, index) {
          final item = stockItems[index];
          return Card(
            elevation: 4,
            margin: const EdgeInsets.symmetric(vertical: 8),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
            ),
            child: ListTile(
              contentPadding:
                  const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              leading: CircleAvatar(
                backgroundColor: Colors.green.shade100,
                child: Text(
                  item["name"].toString()[0],
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
              title: Text(
                item["name"],
                style: const TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 16,
                ),
              ),
              subtitle: Text(
                "Quantity: ${item["quantity"]}\nPrice: ${item["price"]}",
                style: TextStyle(color: Colors.grey[700]),
              ),
              trailing: const Icon(Icons.arrow_forward_ios, size: 18),
            ),
          );
        },
      ),
    );
  }
}
