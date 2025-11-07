import 'package:flutter/material.dart';

class PurchaseHistoryPage extends StatelessWidget {
  const PurchaseHistoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    // mock history data
    final List<Map<String, dynamic>> history = [
      {"item": "Chicken Feed", "amount": 500, "date": "2025-08-10"},
      {"item": "Vaccines", "amount": 1200, "date": "2025-08-15"},
      {"item": "Transport Service", "amount": 800, "date": "2025-08-20"},
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text("Purchase History"),
        backgroundColor: Colors.blue,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: history.length,
        itemBuilder: (context, index) {
          final item = history[index];
          return Card(
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            elevation: 3,
            margin: const EdgeInsets.symmetric(vertical: 8),
            child: ListTile(
              leading: const Icon(Icons.receipt_long, color: Colors.blue),
              title: Text(
                item["item"],
                style:
                    const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              subtitle: Text("Amount: ₹${item["amount"]}\nDate: ${item["date"]}"),
              isThreeLine: true,
              trailing: const Icon(Icons.check_circle, color: Colors.green),
            ),
          );
        },
      ),
    );
  }
}
