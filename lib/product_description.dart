import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import 'package:cutekaya/product.dart';
import 'package:cutekaya/custom_scaffold.dart';
import 'package:cutekaya/Screens/shipping_address_screen.dart';
import 'package:cutekaya/wishlist.dart';
import 'package:cutekaya/Screens/cart_screen.dart';
import 'package:cutekaya/services/wishlist_api.dart';
import 'package:cutekaya/services/product_api.dart';

class ProductDescriptionScreen extends StatefulWidget {
  final Product product;

  const ProductDescriptionScreen({super.key, required this.product});

  static final List<Product> wishlistItems = [];
  static final List<Product> cartItems = [];

  @override
  State<ProductDescriptionScreen> createState() =>
      _ProductDescriptionScreenState();
}

class _ProductDescriptionScreenState extends State<ProductDescriptionScreen> {
  static const String cartApi = 'http://10.223.145.201/cashfree_api/cart.php';

  int _selectedTab = 0;
  bool _isWishlisted = false;
  bool _wishlistLoading = true;
  bool _wishlistUpdating = false;
  bool _cartLoading = false;

  Product? _fullProduct;
  bool _productDetailsLoading = true;

  Product get _product => _fullProduct ?? widget.product;

  @override
  void initState() {
    super.initState();
    _checkWishlist();
    _fetchFullProductDetails();
  }

  // FETCH COMPLETE PRODUCT DATA FROM DATABASE
  Future<void> _fetchFullProductDetails() async {
    final productId = widget.product.productId;

    if (productId == null) {
      if (mounted) {
        setState(() => _productDetailsLoading = false);
      }
      return;
    }

    try {
      final products = await ProductApi.getProducts();

      final matchedProducts = products.where((p) => p.productId == productId);

      if (!mounted) return;

      if (matchedProducts.isNotEmpty) {
        setState(() {
          _fullProduct = matchedProducts.first;
          _productDetailsLoading = false;
        });
      } else {
        setState(() => _productDetailsLoading = false);
      }
    } catch (e) {
      if (!mounted) return;
      setState(() => _productDetailsLoading = false);
    }
  }

  // CHECK WISHLIST
  Future<void> _checkWishlist() async {
    final int? productId = widget.product.productId;

    if (productId == null) {
      if (!mounted) return;
      setState(() => _wishlistLoading = false);
      return;
    }

    try {
      final result = await WishlistApi.isWishlisted(productId);

      if (!mounted) return;

      setState(() {
        _isWishlisted = result;
        _wishlistLoading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() => _wishlistLoading = false);
    }
  }

  // ADD / REMOVE WISHLIST
  Future<void> _toggleWishlist() async {
    final int? productId = widget.product.productId;

    if (productId == null) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Product ID not found')));
      return;
    }

    if (_wishlistLoading || _wishlistUpdating) return;

    setState(() => _wishlistUpdating = true);

    try {
      if (_isWishlisted) {
        await WishlistApi.removeWishlist(productId);

        if (!mounted) return;

        setState(() => _isWishlisted = false);

        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text('Removed from wishlist')));
      } else {
        await WishlistApi.addWishlist(productId);

        if (!mounted) return;

        setState(() => _isWishlisted = true);

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('${_product.title} added to wishlist')),
        );

        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const WishlistScreen()),
        );
      }
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Wishlist error: $e')));
    } finally {
      if (mounted) {
        setState(() => _wishlistUpdating = false);
      }
    }
  }

  // ADD TO BAG
  Future<void> _addToBag() async {
    if (_cartLoading) return;

    final Product product = _product;
    final int? productId = product.productId;

    if (productId == null) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Product ID not found')));
      return;
    }

    setState(() => _cartLoading = true);

    try {
      final prefs = await SharedPreferences.getInstance();
      final int? userId = prefs.getInt('user_id');

      if (userId == null || userId <= 0) {
        if (!mounted) return;

        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text('Please login first')));
        return;
      }

      final String priceValue = product.price.replaceAll(
        RegExp(r'[^0-9.]'),
        '',
      );

      final response = await http.post(
        Uri.parse('$cartApi?action=add'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'user_id': userId,
          'product_id': productId,
          'quantity': 1,
          'product_name': product.title,
          'product_image': product.image,
          'price': priceValue,
        }),
      );

      if (response.statusCode != 200) {
        throw Exception('Server error ${response.statusCode}');
      }

      final data = jsonDecode(response.body);

      if (data['success'] == true) {
        if (!mounted) return;

        if (!ProductDescriptionScreen.cartItems.any(
          (item) => item.productId == productId,
        )) {
          ProductDescriptionScreen.cartItems.add(product);
        }

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('${product.title} added to bag')),
        );

        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) =>
                const CustomScaffold(currentIndex: 5, body: CartScreen()),
          ),
        );
      } else {
        if (!mounted) return;

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              data['message']?.toString() ?? 'Unable to add product',
            ),
          ),
        );
      }
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Cart error: $e')));
    } finally {
      if (mounted) {
        setState(() => _cartLoading = false);
      }
    }
  }

  // PRODUCT IMAGE
  Widget _productImage(String image) {
    if (image.startsWith('http://') || image.startsWith('https://')) {
      return Image.network(
        image,
        width: double.infinity,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) {
          return const Center(
            child: Icon(
              Icons.image_not_supported_outlined,
              size: 40,
              color: Colors.grey,
            ),
          );
        },
      );
    }

    return Image.asset(
      image,
      width: double.infinity,
      fit: BoxFit.cover,
      errorBuilder: (context, error, stackTrace) {
        return const Center(
          child: Icon(
            Icons.image_not_supported_outlined,
            size: 40,
            color: Colors.grey,
          ),
        );
      },
    );
  }

  // DATABASE TEXT
  Widget _databaseText(String text) {
    if (text.trim().isEmpty) {
      return const Text(
        'Information not available.',
        style: TextStyle(fontSize: 14, color: Color(0xFF6B7280)),
      );
    }

    return Text(
      text,
      style: const TextStyle(
        fontSize: 14,
        color: Color(0xFF4A4A57),
        height: 1.65,
      ),
    );
  }

  // DATABASE LIST
  Widget _databaseList(String text) {
    if (text.trim().isEmpty) {
      return _databaseText('');
    }

    final items = text
        .split(RegExp(r'[,;\n]'))
        .map((item) => item.trim())
        .where((item) => item.isNotEmpty)
        .toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: items.map((item) {
        return Padding(
          padding: const EdgeInsets.only(bottom: 10),
          child: _buildHighlight(item),
        );
      }).toList(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final product = _product;

    return CustomScaffold(
      currentIndex: 1,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // PRODUCT IMAGE
              AspectRatio(
                aspectRatio: 1,
                child: Stack(
                  children: [
                    Container(
                      width: double.infinity,
                      color: const Color(0xFFF7F8FA),
                      child: _productImage(product.image),
                    ),
                    Positioned(
                      top: 14,
                      right: 14,
                      child: GestureDetector(
                        onTap: (_wishlistLoading || _wishlistUpdating)
                            ? null
                            : _toggleWishlist,
                        child: Container(
                          width: 42,
                          height: 42,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.08),
                                blurRadius: 8,
                                offset: const Offset(0, 2),
                              ),
                            ],
                          ),
                          child: Center(
                            child: (_wishlistLoading || _wishlistUpdating)
                                ? const SizedBox(
                                    width: 20,
                                    height: 20,
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2,
                                    ),
                                  )
                                : Icon(
                                    _isWishlisted
                                        ? Icons.favorite
                                        : Icons.favorite_border,
                                    color: _isWishlisted
                                        ? Colors.red
                                        : const Color(0xFF1E222E),
                                    size: 22,
                                  ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              // PRODUCT DETAILS
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 20, 20, 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Text(
                          'SHOP GLOW',
                          style: TextStyle(
                            fontSize: 11,
                            letterSpacing: 1.2,
                            fontWeight: FontWeight.w600,
                            color: Color(0xFF6B7280),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Container(
                          width: 4,
                          height: 4,
                          decoration: const BoxDecoration(
                            shape: BoxShape.circle,
                            color: Color(0xFF6B7280),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Flexible(
                          child: Text(
                            '${product.rating} (${product.reviewCount} REVIEWS)',
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontSize: 11,
                              color: Color(0xFF6B7280),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    const Text(
                      'BY CUTEKAYA SKINCARE',
                      style: TextStyle(
                        fontSize: 11,
                        letterSpacing: 1.2,
                        color: Color(0xFF9E9DAA),
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      product.title,
                      style: const TextStyle(
                        fontFamily: 'Georgia',
                        fontSize: 28,
                        fontWeight: FontWeight.w500,
                        color: Color(0xFF1E222E),
                        height: 1.2,
                      ),
                    ),
                    const SizedBox(height: 12),
                    _databaseText(product.description),
                    const SizedBox(height: 18),
                    Row(
                      children: [
                        Text(
                          product.price,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF1E222E),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Flexible(
                          child: Text(
                            product.size,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontSize: 12,
                              color: Color(0xFF8C8A96),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 24),

                    // TABS
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: [
                          _buildTab('Overview', 0),
                          const SizedBox(width: 24),
                          _buildTab('Ingredients', 1),
                          const SizedBox(width: 24),
                          _buildTab('How to use', 2),
                        ],
                      ),
                    ),
                    const SizedBox(height: 8),
                    Container(
                      height: 1,
                      width: double.infinity,
                      color: const Color(0xFFE8E8EE),
                    ),
                    const SizedBox(height: 20),

                    // TAB CONTENT
                    _productDetailsLoading
                        ? const Padding(
                            padding: EdgeInsets.symmetric(vertical: 20),
                            child: Center(child: CircularProgressIndicator()),
                          )
                        : _buildTabContent(),

                    const SizedBox(height: 20),

                    // FEATURES
                    Row(
                      children: [
                        Expanded(
                          child: _buildFeatureCard(
                            Icons.change_history,
                            product.isVegan ? '100% VEGAN' : 'NON VEGAN',
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: _buildFeatureCard(
                            Icons.favorite,
                            product.isCrueltyFree
                                ? 'CRUELTY FREE'
                                : 'NOT CERTIFIED',
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: _buildFeatureCard(
                            Icons.water_drop,
                            product.isParabenFree
                                ? 'PARABEN FREE'
                                : 'CONTAINS PARABEN',
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 24),

                    // PRODUCT HIGHLIGHTS
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(20),
                      color: const Color(0xFFF1F4FE),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'PRODUCT HIGHLIGHTS',
                            style: TextStyle(
                              fontSize: 12,
                              letterSpacing: 2,
                              fontWeight: FontWeight.w600,
                              color: Color(0xFF1E222E),
                            ),
                          ),
                          const SizedBox(height: 16),
                          _databaseList(product.highlights),
                        ],
                      ),
                    ),

                    const SizedBox(height: 24),

                    // ADD TO BAG
                    SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: OutlinedButton(
                        onPressed: _cartLoading ? null : _addToBag,
                        style: OutlinedButton.styleFrom(
                          backgroundColor: Colors.white,
                          foregroundColor: const Color(0xFF1E222E),
                          side: const BorderSide(
                            color: Color(0xFF1E222E),
                            width: 1.2,
                          ),
                          shape: const RoundedRectangleBorder(
                            borderRadius: BorderRadius.zero,
                          ),
                        ),
                        child: _cartLoading
                            ? const SizedBox(
                                width: 20,
                                height: 20,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                ),
                              )
                            : const Text(
                                'ADD TO BAG',
                                style: TextStyle(
                                  fontSize: 12,
                                  letterSpacing: 2,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                      ),
                    ),

                    const SizedBox(height: 12),

                    // BUY NOW
                    SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => ShippingAddressScreen(
                                product: widget.product,
                              ),
                            ),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF181F34),
                          foregroundColor: Colors.white,
                          elevation: 0,
                          shape: const RoundedRectangleBorder(
                            borderRadius: BorderRadius.zero,
                          ),
                        ),
                        child: const Text(
                          'BUY NOW',
                          style: TextStyle(
                            fontSize: 12,
                            letterSpacing: 2,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 24),

                    // RELATED PRODUCTS
                    Row(
                      children: [
                        const Expanded(
                          child: Text(
                            'View more products you may like',
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontFamily: 'Georgia',
                              fontSize: 20,
                              fontWeight: FontWeight.w500,
                              color: Color(0xFF1E222E),
                            ),
                          ),
                        ),
                        TextButton(
                          onPressed: () {},
                          child: const Text(
                            'VIEW ALL',
                            style: TextStyle(
                              fontSize: 11,
                              letterSpacing: 1.5,
                              color: Color(0xFF1E222E),
                              decoration: TextDecoration.underline,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),

                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: _buildRelatedProduct(
                            imagePath: 'assets/images/Hair_Mask.png',
                            category: 'Hair Care',
                            name: 'Keratin Hair Mask',
                            price: '₹950.00',
                          ),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: _buildRelatedProduct(
                            imagePath: 'assets/images/Sun_Cream.png',
                            category: 'SUN PROTECTION',
                            name: 'Broad Spectrum Sun Cream',
                            price: '₹450.00',
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // TAB CONTENT
  Widget _buildTabContent() {
    final product = _product;

    if (_selectedTab == 0) {
      return _databaseText(product.overview);
    }

    if (_selectedTab == 1) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'KEY INGREDIENTS',
            style: TextStyle(
              fontSize: 12,
              letterSpacing: 2,
              fontWeight: FontWeight.w600,
              color: Color(0xFF1E222E),
            ),
          ),
          const SizedBox(height: 16),
          _databaseList(product.ingredients),
        ],
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'HOW TO USE',
          style: TextStyle(
            fontSize: 12,
            letterSpacing: 2,
            fontWeight: FontWeight.w600,
            color: Color(0xFF1E222E),
          ),
        ),
        const SizedBox(height: 16),
        _databaseText(product.howToUse),
      ],
    );
  }

  // TAB BUTTON
  Widget _buildTab(String label, int index) {
    final active = _selectedTab == index;

    return GestureDetector(
      onTap: () {
        setState(() => _selectedTab = index);
      },
      behavior: HitTestBehavior.opaque,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 4),
            child: Text(
              label,
              style: TextStyle(
                fontFamily: 'Georgia',
                fontSize: 15,
                fontWeight: active ? FontWeight.w600 : FontWeight.w400,
                color: active
                    ? const Color(0xFF1E222E)
                    : const Color(0xFF9E9DAA),
              ),
            ),
          ),
          const SizedBox(height: 4),
          AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            height: 2,
            width: active ? 70 : 0,
            color: const Color(0xFF1E222E),
          ),
        ],
      ),
    );
  }

  // FEATURE CARD
  Widget _buildFeatureCard(IconData icon, String label) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 6),
      decoration: BoxDecoration(
        color: const Color(0xFFF1F4FE),
        borderRadius: BorderRadius.circular(2),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 18, color: const Color(0xFF1E222E)),
          const SizedBox(height: 8),
          Text(
            label,
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w700,
              color: Color(0xFF1E222E),
            ),
          ),
        ],
      ),
    );
  }

  // HIGHLIGHT
  Widget _buildHighlight(String text) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Icon(Icons.check, size: 16, color: Color(0xFF1E222E)),
        const SizedBox(width: 10),
        Expanded(
          child: Text(
            text,
            style: const TextStyle(fontSize: 13, color: Color(0xFF1E222E)),
          ),
        ),
      ],
    );
  }

  // RELATED PRODUCT
  Widget _buildRelatedProduct({
    required String imagePath,
    required String category,
    required String name,
    required String price,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AspectRatio(
          aspectRatio: 0.85,
          child: Container(
            color: const Color(0xFFF7F8FA),
            child: Image.asset(
              imagePath,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return const Center(
                  child: Icon(Icons.image_outlined, color: Colors.grey),
                );
              },
            ),
          ),
        ),
        const SizedBox(height: 10),
        Text(
          category,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(
            fontSize: 10,
            letterSpacing: 1.2,
            color: Color(0xFF9E9DAA),
          ),
        ),
        const SizedBox(height: 4),
        Text(
          name,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(
            fontFamily: 'Georgia',
            fontSize: 14,
            color: Color(0xFF1E222E),
          ),
        ),
        const SizedBox(height: 2),
        Text(
          price,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.bold,
            color: Color(0xFF1E222E),
          ),
        ),
      ],
    );
  }
}
