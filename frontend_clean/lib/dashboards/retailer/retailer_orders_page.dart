import 'package:flutter/material.dart';

class RetailerOrderPage extends StatelessWidget {
  const RetailerOrderPage({super.key});

  final List<Map<String, String>> dummyOrders = const [
    {"id": "ORD001", "item": "Chicken", "qty": "10 kg", "status": "Confirmed"},
    {"id": "ORD002", "item": "Eggs", "qty": "20 dozen", "status": "Pending"},
    {"id": "ORD003", "item": "Feed Bags", "qty": "5 bags", "status": "Delivered"},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: const Text("My Orders"),
        backgroundColor: const Color(0xFF128C7E),
      ),
      body: ListView.builder(
        itemCount: dummyOrders.length,
        padding: const EdgeInsets.all(14),
        itemBuilder: (context, index) {
          final order = dummyOrders[index];
          return Card(
            elevation: 3,
            margin: const EdgeInsets.symmetric(vertical: 8),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
            ),
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: Colors.blue.shade100,
                child: Text(order["item"]![0]),
              ),
              title: Text(
                "${order["item"]} - ${order["qty"]}",
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
              subtitle: Text("Order ID: ${order["id"]}"),
              trailing: Text(
                order["status"]!,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: order["status"] == "Confirmed"
                      ? Colors.green
                      : order["status"] == "Pending"
                          ? Colors.orange
                          : Colors.blue,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
