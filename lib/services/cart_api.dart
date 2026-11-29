import 'dart:convert';
import 'package:http/http.dart' as http;

class CartApi {
  static const String baseUrl = 'http://10.223.145.201/cashfree_api/cart.php';

  static Future<Map<String, dynamic>> _request(
    Map<String, dynamic> body,
  ) async {
    try {
      final response = await http.post(
        Uri.parse(baseUrl),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode(body),
      );

      return jsonDecode(response.body);
    } catch (e) {
      return {'success': false, 'message': 'Unable to connect to server'};
    }
  }

  // ADD TO CART
  static Future<Map<String, dynamic>> addToCart({
    required int userId,
    required int productId,
    required String productName,
    required String productImage,
    required double price,
    int quantity = 1,
  }) {
    return _request({
      'action': 'add',
      'user_id': userId,
      'product_id': productId,
      'product_name': productName,
      'product_image': productImage,
      'price': price,
      'quantity': quantity,
    });
  }

  // GET CART
  static Future<Map<String, dynamic>> getCart({required int userId}) {
    return _request({'action': 'get', 'user_id': userId});
  }

  // UPDATE QUANTITY
  static Future<Map<String, dynamic>> updateCart({
    required int userId,
    required int cartId,
    required int quantity,
  }) {
    return _request({
      'action': 'update',
      'user_id': userId,
      'cart_id': cartId,
      'quantity': quantity,
    });
  }

  // REMOVE ITEM
  static Future<Map<String, dynamic>> removeFromCart({
    required int userId,
    required int cartId,
  }) {
    return _request({'action': 'remove', 'user_id': userId, 'cart_id': cartId});
  }

  // CLEAR CART
  static Future<Map<String, dynamic>> clearCart({required int userId}) {
    return _request({'action': 'clear', 'user_id': userId});
  }
}
