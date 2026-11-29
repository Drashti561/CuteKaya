import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:cutekaya/product.dart';

class WishlistApi {
  static const String baseUrl =
      'http://10.223.145.201/cashfree_api/wishlist.php';

  // Temporary user ID
  static const int userId = 1;

  // ================= HELPER =================
  static String _string(dynamic value) {
    return value?.toString() ?? '';
  }

  static double _double(dynamic value) {
    return double.tryParse(value?.toString() ?? '0') ?? 0.0;
  }

  static int _int(dynamic value) {
    return int.tryParse(value?.toString() ?? '0') ?? 0;
  }

  static bool _bool(dynamic value) {
    return value == true || value.toString() == '1';
  }

  // ================= GET WISHLIST =================
  static Future<List<Product>> getWishlist() async {
    final url = Uri.parse('$baseUrl?action=get&user_id=$userId');

    final response = await http.get(url);

    if (response.statusCode != 200) {
      throw Exception('Wishlist server error: ${response.statusCode}');
    }

    final result = jsonDecode(response.body);

    if (result['success'] != true) {
      throw Exception(result['message'] ?? 'Wishlist fetch failed');
    }

    final List data = result['data'] ?? [];

    return data.map((item) {
      return Product(
        productId: _int(item['product_id']),
        title: _string(item['title']),
        subtitle: _string(item['subtitle']),
        price: '₹${_string(item['price'])}',
        image: _string(item['image_url']),
        tag: item['tag']?.toString(),
        description: _string(item['description']),
        overview: _string(item['overview']),
        ingredients: _string(item['ingredients']),
        howToUse: _string(item['how_to_use']),
        highlights: item['highlights'] is List
            ? (item['highlights'] as List).join(', ')
            : _string(item['highlights']),
        size: _string(item['size']).isEmpty ? '50ml' : _string(item['size']),
        rating: _double(item['rating']),
        reviewCount: _int(item['review_count']),
        isVegan: _bool(item['is_vegan']),
        isCrueltyFree: _bool(item['is_cruelty_free']),
        isParabenFree: _bool(item['is_paraben_free']),
      );
    }).toList();
  }

  // ================= ADD WISHLIST =================
  static Future<bool> addWishlist(int productId) async {
    final response = await http.post(
      Uri.parse(baseUrl),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'action': 'add',
        'user_id': userId,
        'product_id': productId,
      }),
    );

    if (response.statusCode != 200) {
      throw Exception('Wishlist add server error');
    }

    final result = jsonDecode(response.body);

    if (result['success'] != true) {
      throw Exception(result['message'] ?? 'Unable to add wishlist');
    }

    return true;
  }

  // ================= REMOVE WISHLIST =================
  static Future<bool> removeWishlist(int productId) async {
    final response = await http.post(
      Uri.parse(baseUrl),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'action': 'remove',
        'user_id': userId,
        'product_id': productId,
      }),
    );

    if (response.statusCode != 200) {
      throw Exception('Wishlist remove server error');
    }

    final result = jsonDecode(response.body);

    if (result['success'] != true) {
      throw Exception(result['message'] ?? 'Unable to remove wishlist');
    }

    return true;
  }

  // ================= CHECK WISHLIST =================
  static Future<bool> isWishlisted(int productId) async {
    final url = Uri.parse(
      '$baseUrl?action=check&user_id=$userId&product_id=$productId',
    );

    final response = await http.get(url);

    if (response.statusCode != 200) {
      throw Exception('Wishlist check server error');
    }

    final result = jsonDecode(response.body);

    if (result['success'] != true) {
      throw Exception(result['message'] ?? 'Wishlist check failed');
    }

    return _bool(result['data']?['is_wishlisted']);
  }
}
