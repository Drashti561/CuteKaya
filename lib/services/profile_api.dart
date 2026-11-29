import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;

class ProfileApi {
  static const String baseUrl = 'http://10.223.145.201/cashfree_api/';

  // GET PROFILE
  static Future<Map<String, dynamic>> getProfile(int userId) async {
    try {
      final response = await http
          .post(
            Uri.parse('${baseUrl}get_profile.php'),
            headers: {'Content-Type': 'application/json'},
            body: jsonEncode({'user_id': userId}),
          )
          .timeout(const Duration(seconds: 20));

      final data = jsonDecode(response.body);

      if (response.statusCode == 200 && data['success'] == true) {
        return {
          'success': true,
          'profile': data['profile'],
          'message': data['message'],
        };
      }

      return {
        'success': false,
        'message': data['message'] ?? 'Unable to load profile',
      };
    } catch (e) {
      return {'success': false, 'message': 'Server connection failed: $e'};
    }
  }

  // UPDATE PROFILE
  static Future<Map<String, dynamic>> updateProfile({
    required int id,
    required String fullName,
    required String email,
    required String mobile,
    required String dateOfBirth,
  }) async {
    try {
      final response = await http
          .post(
            Uri.parse('${baseUrl}update_profile.php'),
            headers: {'Content-Type': 'application/json'},
            body: jsonEncode({
              'user_id': id,
              'full_name': fullName,
              'email': email,
              'mobile': mobile,
              'dob': dateOfBirth,
            }),
          )
          .timeout(const Duration(seconds: 20));

      final data = jsonDecode(response.body);

      return {
        'success': data['success'] == true,
        'message': data['message'] ?? 'Profile update failed',
      };
    } catch (e) {
      return {'success': false, 'message': 'Server connection failed: $e'};
    }
  }

  // UPLOAD PROFILE IMAGE
  static Future<Map<String, dynamic>> uploadProfileImage({
    required int userId,
    required File image,
  }) async {
    try {
      final request = http.MultipartRequest(
        'POST',
        Uri.parse('${baseUrl}upload_profile_image.php'),
      );

      request.fields['user_id'] = userId.toString();

      request.files.add(
        await http.MultipartFile.fromPath('profile_image', image.path),
      );

      final streamedResponse = await request.send().timeout(
        const Duration(seconds: 40),
      );

      final response = await http.Response.fromStream(streamedResponse);
      final data = jsonDecode(response.body);

      return {
        'success': data['success'] == true,
        'message': data['message'] ?? 'Image upload failed',
        'image_path': data['image_path'],
      };
    } catch (e) {
      return {'success': false, 'message': 'Image upload failed: $e'};
    }
  }
}
