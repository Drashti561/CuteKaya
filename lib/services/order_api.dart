
import 'dart:convert';
import 'package:http/http.dart' as http;

class OrderApi {
  static const String baseUrl =
      'http://10.223.145.201/cashfree_api/place_order.php';

  static Future<Map<String, dynamic>> placeOrder({
    required int userId,
    required int addressId,
    required String deliveryMethod,
    required String paymentMethod,
    required double subtotal,
    required double shipping,
    required double tax,
    required double totalAmount,
    required List<Map<String, dynamic>> items,
  }) async {
    try {
      final response = await http.post(
        Uri.parse(baseUrl),
        headers: {
          'Content-Type': 'application/json',
        },
        body: jsonEncode({
          'user_id': userId,
          'address_id': addressId,
          'delivery_method': deliveryMethod,
          'payment_method': paymentMethod,
          'subtotal': subtotal,
          'shipping': shipping,
          'tax': tax,
          'total_amount': totalAmount,
          'items': items,
        }),
      );

      final decoded = jsonDecode(response.body);

      if (decoded is! Map<String, dynamic>) {
        throw Exception('Invalid server response');
      }

      final result = decoded;
      final success = result['success'] == true;

      if (response.statusCode != 200 || !success) {
        throw Exception(
          result['message']?.toString() ?? 'Order failed',
        );
      }

      return result;
    } catch (e) {
      throw Exception('Order API Error: $e');
    }
  }
}
