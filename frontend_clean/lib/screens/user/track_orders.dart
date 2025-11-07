import 'package:flutter/material.dart';

class TrackOrdersPage extends StatelessWidget {
  const TrackOrdersPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Mock orders
    final List<Map<String, dynamic>> orders = [
      {"id": "ORD123", "status": "Pending", "date": "2025-08-25"},
      {"id": "ORD124", "status": "Shipped", "date": "2025-08-27"},
      {"id": "ORD125", "status": "Delivered", "date": "2025-08-29"},
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text("Track Orders"),
        backgroundColor: Colors.green,
      ),
      body: ListView.builder(
        itemCount: orders.length,
        itemBuilder: (context, index) {
          final order = orders[index];
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            child: ListTile(
              leading: const Icon(Icons.delivery_dining, color: Colors.green),
              title: Text("Order ID: ${order['id']}"),
              subtitle: Text("Status: ${order['status']}\nDate: ${order['date']}"),
              isThreeLine: true,
            ),
          );
        },
      ),
    );
  }
}
