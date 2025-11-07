import 'package:flutter/material.dart';

class FarmerEarningsPage extends StatelessWidget {
  const FarmerEarningsPage({super.key});

  // Mock data (replace with backend later)
  final List<Map<String, dynamic>> sales = const [
    {"item": "Eggs", "quantity": 100, "revenue": 1500},
    {"item": "Broiler Chickens", "quantity": 20, "revenue": 4000},
    {"item": "Chicken Feed", "quantity": 10, "revenue": 1200},
    {"item": "Organic Eggs", "quantity": 50, "revenue": 1000},
  ];

  int getTotalEarnings() {
    return sales.fold(0, (sum, item) => sum + item["revenue"] as int);
  }

  @override
  Widget build(BuildContext context) {
    final totalEarnings = getTotalEarnings();

    return Scaffold(
      appBar: AppBar(
        title: const Text("Earnings"),
        backgroundColor: Colors.green,
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Total Earnings Card
          Container(
            width: double.infinity,
            margin: const EdgeInsets.all(16),
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.green.shade100,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 6,
                  offset: const Offset(0, 4),
                )
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "Total Earnings",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                Text(
                  "₹ $totalEarnings",
                  style: const TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Colors.green,
                  ),
                ),
              ],
            ),
          ),

          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Text(
              "Recent Sales",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
          ),

          // Recent Sales List
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: sales.length,
              itemBuilder: (context, index) {
                final sale = sales[index];
                return Card(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  elevation: 2,
                  margin: const EdgeInsets.symmetric(vertical: 6),
                  child: ListTile(
                    contentPadding: const EdgeInsets.all(16),
                    leading: CircleAvatar(
                      backgroundColor: Colors.green.shade200,
                      child: const Icon(Icons.attach_money, color: Colors.white),
                    ),
                    title: Text(
                      sale["item"],
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Text("Quantity: ${sale["quantity"]}"),
                    trailing: Text(
                      "₹ ${sale["revenue"]}",
                      style: const TextStyle(
                          fontWeight: FontWeight.bold, color: Colors.green),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

