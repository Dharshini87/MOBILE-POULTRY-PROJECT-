import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'chat_page.dart';

class RetailerListPage extends StatelessWidget {
  const RetailerListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Select Retailer to Chat"),
        backgroundColor: Colors.green,
      ),
      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance
            .collection("users")
            .where("role", isEqualTo: "retailer") // ✅ only retailers
            .snapshots(),
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return const Center(child: Text("Error loading retailers"));
          }
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          final retailers = snapshot.data!.docs;

          if (retailers.isEmpty) {
            return const Center(child: Text("No retailers found"));
          }

          return ListView.builder(
            itemCount: retailers.length,
            itemBuilder: (context, index) {
              final retailer = retailers[index];
              final retailerName = retailer["name"] ?? retailer["email"];
              final retailerId = retailer.id;

              return ListTile(
                leading: const CircleAvatar(
                  backgroundColor: Colors.green,
                  child: Icon(Icons.person, color: Colors.white),
                ),
                title: Text(retailerName),
                subtitle: Text(retailer["email"] ?? ""),
                trailing: const Icon(Icons.chat, color: Colors.green),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => ChatPage(
                        otherUserId: retailerId,
                        otherUserName: retailerName,
                      ),
                    ),
                  );
                },
              );
            },
          );
        },
      ),
    );
  }
}
