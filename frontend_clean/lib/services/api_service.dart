import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/user_model.dart';

class ApiService {
  static const String baseUrl = "http://192.168.1.3:5000"; // For Android emulator

  // 🔹 Create a poultry batch
  static Future<bool> createBatch(
      String name, int quantity, String location, String token) async {
    final response = await http.post(
      Uri.parse("$baseUrl/batch/create"),
      headers: {
        "Content-Type": "application/json",
        "Authorization": "Bearer $token",
      },
      body: jsonEncode({
        "name": name,
        "quantity": quantity,
        "location": location,
      }),
    );

    return response.statusCode == 201;
  }

  // 🔹 Fetch farmer’s batches
  static Future<List<PoultryBatch>> getBatches(String token) async {
    final response = await http.get(
      Uri.parse("$baseUrl/batch/my-batches"),
      headers: {
        "Authorization": "Bearer $token",
      },
    );

    if (response.statusCode == 200) {
      List<dynamic> body = jsonDecode(response.body);
      return body.map((json) => PoultryBatch.fromJson(json)).toList();
    } else {
      throw Exception("Failed to load batches");
    }
  }
}
