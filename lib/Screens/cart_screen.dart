import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import 'package:cutekaya/product.dart';
import 'package:cutekaya/Screens/shipping_address_screen.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  static const String cartApi = 'http://10.223.145.201/cashfree_api/cart.php';

  List<Product> _cartItems = [];
  Map<int, int> _quantities = {};

  bool _loading = true;
  int? _userId;

  final Color _darkNavy = const Color(0xFF131D31);
  final Color _textGrey = const Color(0xFF6B7280);
  final Color _bgLight = const Color(0xFFF8F9FA);

  @override
  void initState() {
    super.initState();
    _loadCart();
  }

  double _parsePrice(String price) {
    return double.tryParse(price.replaceAll(RegExp(r'[^0-9.]'), '')) ?? 0.0;
  }

  String _formatPrice(double price) {
    return '₹${price.toStringAsFixed(2)}';
  }

  double get _subtotal {
    double total = 0;

    for (final item in _cartItems) {
      final id = item.productId ?? 0;
      final quantity = _quantities[id] ?? 1;

      total += _parsePrice(item.price) * quantity;
    }

    return total;
  }

  Future<void> _loadCart() async {
    if (!mounted) return;

    setState(() {
      _loading = true;
    });

    try {
      final prefs = await SharedPreferences.getInstance();
      _userId = prefs.getInt('user_id');

      if (_userId == null || _userId! <= 0) {
        if (!mounted) return;

        setState(() {
          _cartItems = [];
          _quantities = {};
        });

        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text('Please login first')));
        return;
      }

      final response = await http.get(
        Uri.parse('$cartApi?action=get&user_id=$_userId'),
      );

      if (response.statusCode != 200) {
        throw Exception('Server error: ${response.statusCode}');
      }

      final data = jsonDecode(response.body);

      if (data['success'] != true) {
        throw Exception(data['message'] ?? 'Unable to load cart');
      }

      final List items = data['items'] ?? [];
      final List<Product> products = [];
      final Map<int, int> quantities = {};

      for (final row in items) {
        final item = Map<String, dynamic>.from(row);

        final productId = int.tryParse('${item['product_id']}') ?? 0;

        final quantity = int.tryParse('${item['quantity']}') ?? 1;

        if (productId <= 0) continue;

        products.add(
          Product(
            productId: productId,
            title: '${item['title'] ?? ''}',
            subtitle: '${item['subtitle'] ?? ''}',
            price: '${item['price'] ?? '0'}',
            image: '${item['image'] ?? ''}',
          ),
        );

        quantities[productId] = quantity;
      }

      if (!mounted) return;

      setState(() {
        _cartItems = products;
        _quantities = quantities;
      });
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Cart loading error: $e')));
    } finally {
      if (mounted) {
        setState(() {
          _loading = false;
        });
      }
    }
  }

  Future<void> _removeItem(int index) async {
    if (index < 0 || index >= _cartItems.length) return;

    final product = _cartItems[index];
    final productId = product.productId;

    if (_userId == null || productId == null) return;

    try {
      final response = await http.post(
        Uri.parse('$cartApi?action=remove'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({'user_id': _userId, 'product_id': productId}),
      );

      final data = jsonDecode(response.body);

      if (response.statusCode == 200 && data['success'] == true) {
        if (!mounted) return;

        setState(() {
          _cartItems.removeAt(index);
          _quantities.remove(productId);
        });

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Product removed from cart')),
        );
      } else {
        if (!mounted) return;

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('${data['message'] ?? 'Remove failed'}')),
        );
      }
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Remove error: $e')));
    }
  }

  void _buyNow() {
    if (_cartItems.isEmpty) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Your cart is empty')));
      return;
    }

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ShippingAddressScreen(product: _cartItems.first),
      ),
    );
  }

  Widget _productImage(String image) {
    if (image.startsWith('http://') || image.startsWith('https://')) {
      return Image.network(
        image,
        width: 105,
        height: 125,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) {
          return _imageError();
        },
      );
    }

    return Image.asset(
      image,
      width: 105,
      height: 125,
      fit: BoxFit.cover,
      errorBuilder: (context, error, stackTrace) {
        return _imageError();
      },
    );
  }

  Widget _imageError() {
    return Container(
      width: 105,
      height: 125,
      color: _bgLight,
      child: const Icon(Icons.image_not_supported),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 25),
                Text(
                  'Your Cart',
                  style: TextStyle(
                    fontSize: 32,
                    fontFamily: 'Serif',
                    color: _darkNavy,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  '${_cartItems.length} items in your collection',
                  style: TextStyle(fontSize: 14, color: _textGrey),
                ),
                const SizedBox(height: 25),
                Expanded(
                  child: _loading
                      ? const Center(child: CircularProgressIndicator())
                      : _cartItems.isEmpty
                      ? Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.shopping_bag_outlined,
                                size: 65,
                                color: _textGrey,
                              ),
                              const SizedBox(height: 15),
                              Text(
                                'Your cart is empty',
                                style: TextStyle(
                                  fontSize: 18,
                                  color: _darkNavy,
                                  fontFamily: 'Serif',
                                ),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                'Add your favorite products to your cart.',
                                style: TextStyle(
                                  fontSize: 14,
                                  color: _textGrey,
                                ),
                              ),
                            ],
                          ),
                        )
                      : RefreshIndicator(
                          onRefresh: _loadCart,
                          child: ListView.builder(
                            physics: const AlwaysScrollableScrollPhysics(),
                            itemCount: _cartItems.length,
                            itemBuilder: (context, index) {
                              final item = _cartItems[index];
                              final id = item.productId ?? 0;
                              final quantity = _quantities[id] ?? 1;

                              return Container(
                                margin: const EdgeInsets.only(bottom: 20),
                                padding: const EdgeInsets.only(bottom: 20),
                                decoration: const BoxDecoration(
                                  border: Border(
                                    bottom: BorderSide(
                                      color: Color(0xFFE5E7EB),
                                    ),
                                  ),
                                ),
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    ClipRRect(
                                      borderRadius: BorderRadius.circular(4),
                                      child: _productImage(item.image),
                                    ),
                                    const SizedBox(width: 15),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Row(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Expanded(
                                                child: Text(
                                                  item.title,
                                                  style: TextStyle(
                                                    fontSize: 17,
                                                    fontFamily: 'Serif',
                                                    color: _darkNavy,
                                                  ),
                                                ),
                                              ),
                                              GestureDetector(
                                                onTap: () => _removeItem(index),
                                                child: Icon(
                                                  Icons.close,
                                                  size: 20,
                                                  color: _textGrey,
                                                ),
                                              ),
                                            ],
                                          ),
                                          const SizedBox(height: 5),
                                          Text(
                                            item.subtitle,
                                            style: TextStyle(
                                              fontSize: 12,
                                              color: _textGrey,
                                            ),
                                          ),
                                          const SizedBox(height: 15),
                                          Text(
                                            'Qty: $quantity',
                                            style: TextStyle(
                                              fontSize: 13,
                                              color: _textGrey,
                                            ),
                                          ),
                                          const SizedBox(height: 10),
                                          Text(
                                            item.price,
                                            style: TextStyle(
                                              fontSize: 16,
                                              fontWeight: FontWeight.w600,
                                              color: _darkNavy,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              );
                            },
                          ),
                        ),
                ),
              ],
            ),
          ),
        ),
        Container(
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 15),
          decoration: BoxDecoration(
            color: Colors.white,
            border: Border(top: BorderSide(color: const Color(0xFFE5E7EB))),
          ),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Subtotal',
                    style: TextStyle(fontSize: 16, color: _darkNavy),
                  ),
                  Text(
                    _formatPrice(_subtotal),
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: _darkNavy,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  onPressed: _loading ? null : _buyNow,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: _darkNavy,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(4),
                    ),
                    elevation: 0,
                  ),
                  child: const Text(
                    'BUY NOW',
                    style: TextStyle(
                      fontSize: 14,
                      letterSpacing: 1.5,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 15),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.lock_outline, size: 15, color: _textGrey),
                  const SizedBox(width: 8),
                  Text(
                    'Secure Checkout',
                    style: TextStyle(fontSize: 12, color: _textGrey),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}
