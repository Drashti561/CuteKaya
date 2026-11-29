import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

class LoginApi {
  static const String baseUrl = 'http://10.223.145.201/cashfree_api/login.php';

  static Future<Map<String, dynamic>> login({
    required String email,
    required String password,
  }) async {
    try {
      debugPrint('LOGIN POST START');

      final response = await http
          .post(
            Uri.parse(baseUrl),
            headers: {
              'Content-Type': 'application/json',
              'Accept': 'application/json',
            },
            body: jsonEncode({'email': email.trim(), 'password': password}),
          )
          .timeout(const Duration(seconds: 20));

      debugPrint('LOGIN STATUS: ${response.statusCode}');
      debugPrint('LOGIN BODY: ${response.body}');

      final decoded = jsonDecode(response.body);

      if (decoded is! Map) {
        return {'success': false, 'message': "Invalid server response"};
      }

      final user = decoded['user'];

      int? userId = int.tryParse(
        (decoded['user_id'] ?? decoded['id'] ?? '').toString(),
      );

      if (userId == null && user is Map) {
        userId = int.tryParse((user['user_id'] ?? user['id'] ?? '').toString());
      }

      return {
        'success': decoded['success'] == true,
        'message': decoded['message'] ?? 'Login failed',
        'user_id': userId,
        'user': user,
      };
    } catch (e) {
      debugPrint('LOGIN ERROR: $e');

      return {'success': false, 'message': 'Unable to connect to server: $e'};
    }
  }
}
