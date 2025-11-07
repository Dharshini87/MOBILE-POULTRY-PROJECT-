import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:firebase_auth/firebase_auth.dart';

class OrdersService {
  static const String baseUrl = "http://192.168.1.3:5000/api"; // change if backend URL differs

  static Future<String?> _getToken() async {
    final user = FirebaseAuth.instance.currentUser;
    return await user?.getIdToken(true);
  }

  /// 👨‍🌾 Farmer fetches their orders
  static Future<List<dynamic>> fetchFarmerOrders(String farmerUid) async {
    final token = await _getToken();
    if (token == null) throw Exception("User not logged in");

    final res = await http.get(
      Uri.parse("$baseUrl/orders/farmer/$farmerUid"),
      headers: {"Authorization": "Bearer $token"},
    );

    if (res.statusCode == 200) {
      final data = jsonDecode(res.body);
      return (data["orders"] ?? []) as List<dynamic>;
    } else {
      throw Exception("Failed to fetch farmer orders: ${res.body}");
    }
  }

  /// 🛒 Retailer creates new order
  static Future<Map<String, dynamic>> createOrder({
    required String farmerUid,
    required List<Map<String, dynamic>> items,
    required String deliveryAddress,
  }) async {
    final token = await _getToken();
    if (token == null) throw Exception("User not logged in");

    final retailerUid = FirebaseAuth.instance.currentUser?.uid;
    if (retailerUid == null) throw Exception("Retailer not logged in");

    final normalizedItems = items.map((e) {
      return {
        "itemType": e["itemType"],
        "qty": e["qty"] ?? 1,
      };
    }).toList();

    final res = await http.post(
      Uri.parse("$baseUrl/orders"),
      headers: {
        "Authorization": "Bearer $token",
        "Content-Type": "application/json",
      },
      body: jsonEncode({
        "farmerUid": farmerUid,
        "retailerUid": retailerUid,
        "items": normalizedItems,
        "deliveryAddress": deliveryAddress,
      }),
    );

    if (res.statusCode == 200 || res.statusCode == 201) {
      return jsonDecode(res.body);
    } else {
      throw Exception("Failed to create order: ${res.body}");
    }
  }

  /// 📋 Retailer fetches all farmers (for dropdown)
  static Future<List<Map<String, dynamic>>> fetchFarmers() async {
    final token = await _getToken();
    if (token == null) throw Exception("User not logged in");

    final res = await http.get(
      Uri.parse("$baseUrl/users/farmers"),
      headers: {"Authorization": "Bearer $token"},
    );

    if (res.statusCode == 200) {
      final data = jsonDecode(res.body);
      return List<Map<String, dynamic>>.from(data["farmers"] ?? []);
    } else {
      throw Exception("Failed to fetch farmers: ${res.body}");
    }
  }
}
