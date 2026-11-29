import 'dart:convert';
import 'package:http/http.dart' as http;

class CashfreeService {
  static const String baseUrl = "http://10.223.145.201/cashfree_api";

  // CREATE PAYMENT ORDER
  static Future<Map<String, dynamic>> createOrder({
    required String name,
    required String email,
    required String phone,
    required double amount,
  }) async {
    final url = Uri.parse("$baseUrl/create_order.php");

    final response = await http.post(
      url,
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({
        "name": name,
        "email": email,
        "phone": phone,
        "amount": amount,
      }),
    );

    final result = jsonDecode(response.body);

    if (response.statusCode == 200 && result["success"] == true) {
      return Map<String, dynamic>.from(result);
    }

    throw Exception(result["message"] ?? "Order creation failed");
  }

  // VERIFY PAYMENT
  static Future<Map<String, dynamic>> verifyPayment(String orderId) async {
    final url = Uri.parse(
      "$baseUrl/verify_payment.php?order_id=${Uri.encodeQueryComponent(orderId)}",
    );

    final response = await http.get(url);

    final result = jsonDecode(response.body);

    if (response.statusCode == 200 && result["success"] == true) {
      return Map<String, dynamic>.from(result);
    }

    throw Exception(result["message"] ?? "Payment verification failed");
  }
}
