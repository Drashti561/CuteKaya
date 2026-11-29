import 'dart:convert';
import 'package:http/http.dart' as http;

class OtpApi {
  // Tamara PHP server nu URL
  static const String baseUrl = 'http://10.223.145.201/cashfree_api/';

  // PHP session cookie maintain karva
  static String? _sessionCookie;

  static Future<Map<String, dynamic>> _post(
    String file,
    Map<String, dynamic> data,
  ) async {
    final response = await http.post(
      Uri.parse('$baseUrl$file'),
      headers: {
        'Content-Type': 'application/json',
        if (_sessionCookie != null) 'Cookie': _sessionCookie!,
      },
      body: jsonEncode(data),
    );

    // PHP session cookie save
    final setCookie = response.headers['set-cookie'];
    if (setCookie != null) {
      _sessionCookie = setCookie.split(';').first;
    }

    return jsonDecode(response.body) as Map<String, dynamic>;
  }

  // SEND OTP
  static Future<Map<String, dynamic>> sendOtp(String email) {
    return _post('send_otp.php', {'email': email});
  }

  // VERIFY OTP
  static Future<Map<String, dynamic>> verifyOtp(String email, String otp) {
    return _post('verify_otp.php', {'email': email, 'otp': otp});
  }

  // RESET PASSWORD
  static Future<Map<String, dynamic>> resetPassword(
    String email,
    String password,
  ) {
    return _post('reset_password.php', {
      'email': email,
      'new_password': password,
    });
  }
}
