
import 'dart:convert';
import 'package:http/http.dart' as http;

class RegisterApi {
  static const String baseUrl =
      'http://10.223.145.201/cashfree_api/register.php';

  static Future<Map<String, dynamic>> registerUser({
    required String fullName,
    required String email,
    required String password,
  }) async {
    try {
      final response = await http.post(
        Uri.parse(baseUrl),
        headers: {
          'Content-Type': 'application/json',
        },
        body: jsonEncode({
          'full_name': fullName,
          'email': email,
          'password': password,
        }),
      );

      final responseBody = response.body.trim();

      // PHP error HTML check
      if (responseBody.startsWith('<') ||
          responseBody.contains('<br') ||
          responseBody.contains('<!DOCTYPE')) {
        throw Exception(
          'PHP API error. Check register.php and PHP errors.',
        );
      }

      final data = jsonDecode(responseBody);

      if (response.statusCode == 200 && data['success'] == true) {
        return data;
      }

      throw Exception(
        data['message'] ?? 'Registration failed',
      );
    } catch (e) {
      throw Exception(
        e.toString().replaceFirst('Exception: ', ''),
      );
    }
  }
}
