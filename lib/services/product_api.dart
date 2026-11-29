import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:cutekaya/product.dart';

class ProductApi {
  static const String baseUrl =
      'http://10.223.145.201/cashfree_api/products.php';

  static Future<List<Product>> getProducts({String search = ''}) async {
    try {
      final uri = Uri.parse(baseUrl).replace(
        queryParameters: search.trim().isEmpty
            ? null
            : {'search': search.trim()},
      );

      final response = await http.get(uri);

      if (response.statusCode != 200) {
        throw Exception('Server error: ${response.statusCode}');
      }

      final result = jsonDecode(response.body);

      if (result is! Map) {
        throw Exception('Invalid server response');
      }

      if (result['success'] != true) {
        throw Exception(result['message'] ?? 'Products not found');
      }

      final dynamic rawData = result['data'] ?? result['products'] ?? [];

      if (rawData is! List) {
        throw Exception('Invalid product data');
      }

      return rawData.map<Product>((item) {
        final Map<String, dynamic> p = Map<String, dynamic>.from(item);

        // Product ID – support multiple possible API keys
        final dynamic rawId =
            p['product_id'] ??
            p['productId'] ??
            p['id'] ??
            p['ID'] ??
            p['ProductID'] ??
            p['pid'];

        final int? id = int.tryParse(rawId.toString());

        return Product(
          productId: id,
          title: (p['title'] ?? p['product_name'] ?? p['name'] ?? '')
              .toString(),
          subtitle: (p['subtitle'] ?? p['category_name'] ?? p['category'] ?? '')
              .toString(),
          price: '₹${p['price'] ?? 0}',
          image: (p['image_url'] ?? p['product_image'] ?? p['image'] ?? '')
              .toString(),
          tag: p['tag']?.toString(),
          description: (p['description'] ?? '').toString(),
          overview: (p['overview'] ?? '').toString(),
          ingredients: (p['ingredients'] ?? '').toString(),
          howToUse: (p['how_to_use'] ?? p['howToUse'] ?? '').toString(),
          highlights: (p['highlights'] ?? '').toString(),
          size: (p['size'] ?? '50ml').toString(),
          rating: double.tryParse('${p['rating'] ?? 0}') ?? 0.0,
          reviewCount:
              int.tryParse('${p['review_count'] ?? p['reviewCount'] ?? 0}') ??
              0,
          isVegan: p['is_vegan'] == 1 || p['is_vegan'] == true,
          isCrueltyFree:
              p['is_cruelty_free'] == 1 || p['is_cruelty_free'] == true,
          isParabenFree:
              p['is_paraben_free'] == 1 || p['is_paraben_free'] == true,
        );
      }).toList();
    } catch (e) {
      throw Exception('Product API Error: $e');
    }
  }
}
