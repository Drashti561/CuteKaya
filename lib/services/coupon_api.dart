import 'dart:convert';
import 'package:http/http.dart' as http;

class CouponApi {
  static const String baseUrl = 'http://10.223.145.201/cashfree_api/';

  static Future<Map<String, dynamic>> validateCoupon({
    required String couponCode,
    required double subtotal,
  }) async {
    final response = await http.post(
      Uri.parse('${baseUrl}validate_coupon.php'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'coupon_code': couponCode, 'subtotal': subtotal}),
    );

    if (response.statusCode != 200) {
      throw Exception('Unable to validate coupon.');
    }

    return jsonDecode(response.body);
  }
}
