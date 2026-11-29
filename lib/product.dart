import 'dart:convert';

class Product {
  final int? productId;
  final String title;
  final String subtitle;
  final String price;
  final String image;
  final String? tag;
  final String description;
  final String overview;
  final String ingredients;
  final String howToUse;
  final String highlights;
  final String size;
  final double rating;
  final int reviewCount;
  final bool isVegan;
  final bool isCrueltyFree;
  final bool isParabenFree;

  Product({
    this.productId,
    required this.title,
    required this.subtitle,
    required this.price,
    required this.image,
    this.tag,
    this.description = '',
    this.overview = '',
    this.ingredients = '',
    this.howToUse = '',
    this.highlights = '',
    this.size = '50ml',
    this.rating = 0.0,
    this.reviewCount = 0,
    this.isVegan = true,
    this.isCrueltyFree = true,
    this.isParabenFree = true,
  });

  // PRODUCT ID PROPERLY FIND KARVA
  static int? _getProductId(Map<String, dynamic> json) {
    final possibleKeys = [
      'product_id',
      'productId',
      'id',
      'ProductID',
      'ID',
      'pid',
      'item_id',
    ];

    for (final key in possibleKeys) {
      final value = json[key];

      if (value != null) {
        final id = int.tryParse(value.toString());

        if (id != null && id > 0) {
          return id;
        }
      }
    }

    return null;
  }

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      productId: _getProductId(json),

      title: '${json['title'] ?? json['product_name'] ?? json['name'] ?? ''}',

      subtitle: "${json['subtitle'] ?? json['category_name'] ?? ''}",

      price: "${json['price'] ?? '0'}",

      image:
          "${json['image'] ?? json['product_image'] ?? json['image_url'] ?? ''}",

      tag: json['tag']?.toString(),

      description: "${json['description'] ?? ''}",

      overview: "${json['overview'] ?? ''}",

      ingredients: "${json['ingredients'] ?? ''}",

      howToUse: "${json['how_to_use'] ?? json['howToUse'] ?? ''}",

      highlights: "${json['highlights'] ?? ''}",

      size: "${json['size'] ?? '50ml'}",

      rating: double.tryParse("${json['rating'] ?? 0}") ?? 0.0,

      reviewCount:
          int.tryParse("${json['review_count'] ?? json['reviewCount'] ?? 0}") ??
          0,

      isVegan: json['is_vegan'] == 1 || json['is_vegan'] == true,

      isCrueltyFree:
          json['is_cruelty_free'] == 1 || json['is_cruelty_free'] == true,

      isParabenFree:
          json['is_paraben_free'] == 1 || json['is_paraben_free'] == true,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'product_id': productId,
      'title': title,
      'subtitle': subtitle,
      'price': price,
      'image': image,
      'tag': tag,
      'description': description,
      'overview': overview,
      'ingredients': ingredients,
      'how_to_use': howToUse,
      'highlights': highlights,
      'size': size,
      'rating': rating,
      'review_count': reviewCount,
      'is_vegan': isVegan,
      'is_cruelty_free': isCrueltyFree,
      'is_paraben_free': isParabenFree,
    };
  }

  static List<Product> decodeProducts(String responseBody) {
    try {
      final decoded = jsonDecode(responseBody);

      dynamic productsData = decoded;

      if (decoded is Map) {
        productsData =
            decoded['products'] ?? decoded['data'] ?? decoded['items'] ?? [];
      }

      if (productsData is List) {
        return productsData.map((e) {
          return Product.fromJson(Map<String, dynamic>.from(e));
        }).toList();
      }

      return [];
    } catch (e) {
      return [];
    }
  }
}
