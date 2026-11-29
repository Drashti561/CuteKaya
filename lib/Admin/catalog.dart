import 'package:flutter/material.dart';
import 'dart:convert';
import 'dart:typed_data';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'dashboard.dart';
import 'add_product.dart';
import 'notification.dart';
import 'manage_orders.dart';
import 'manage_customer.dart';
import 'profile.dart';
import 'marketing_coupons.dart';
import 'customer_reviews.dart';

// Shared product list
final List<Map<String, dynamic>> globalProducts = [];

class CatalogPage extends StatefulWidget {
  const CatalogPage({super.key});

  @override
  State<CatalogPage> createState() => _CatalogPageState();
}

class _CatalogPageState extends State<CatalogPage> {
  static const String apiUrl =
      'http://10.223.145.201/cashfree_api/products.php';

  String _searchQuery = '';
  String _selectedCategory = 'ALL PRODUCTS';
  bool _showSearchBar = false;
  bool _isLoading = true;
  String _errorMessage = '';

  final TextEditingController _searchCtrl = TextEditingController();

  @override
  void initState() {
    super.initState();
    fetchProducts();
  }

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  // =========================================
  // FETCH PRODUCTS FROM DATABASE
  // =========================================
  Future<void> fetchProducts() async {
    if (mounted) {
      setState(() {
        _isLoading = true;
        _errorMessage = '';
      });
    }

    try {
      final response = await http.get(Uri.parse(apiUrl));

      if (response.statusCode == 200) {
        final decoded = jsonDecode(response.body);

        if (decoded['success'] == true && decoded['data'] is List) {
          final List<dynamic> data = decoded['data'];
          final List<Map<String, dynamic>> fetchedProducts = [];

          for (final product in data) {
            final int stock =
                int.tryParse(product['stock']?.toString() ?? '0') ?? 0;

            final int productId =
                int.tryParse(product['product_id']?.toString() ?? '0') ?? 0;

            final double price =
                double.tryParse(product['price']?.toString() ?? '0') ?? 0;

            final String imageUrl = product['image_url']?.toString() ?? '';

            final String status;
            final Color statusColor;

            if (stock <= 0) {
              status = "OUT OF STOCK";
              statusColor = const Color(0xFF9E9E9E);
            } else if (stock <= 5) {
              status = "LOW STOCK";
              statusColor = const Color(0xFFE53935);
            } else {
              status = "IN STOCK";
              statusColor = const Color(0xFF4CAF50);
            }

            fetchedProducts.add({
              'product_id': productId,
              'imagePath': imageUrl,
              'imageBytes': null,
              'title': product['title']?.toString() ?? '',
              'status': status,
              'statusColor': statusColor,
              'sku': 'SKU: CK-${productId.toString().padLeft(3, '0')}',
              'price': '₹${price.toStringAsFixed(2)}',
              'inventoryLabel': stock > 0 && stock <= 5
                  ? 'CRITICAL'
                  : 'INVENTORY',
              'inventoryValue': '$stock units',
              'inventoryColor': stock > 0 && stock <= 5
                  ? const Color(0xFFE53935)
                  : const Color(0xFF0A1F33),
              'isLowStock': stock > 0 && stock <= 5,
              'category': 'ALL PRODUCTS',
              'category_id': product['category_id'],
            });
          }

          if (!mounted) return;

          setState(() {
            globalProducts
              ..clear()
              ..addAll(fetchedProducts);
            _isLoading = false;
            _errorMessage = '';
          });
        } else {
          if (!mounted) return;

          setState(() {
            _isLoading = false;
            _errorMessage =
                decoded['message']?.toString() ?? 'Products not found';
          });
        }
      } else {
        if (!mounted) return;

        setState(() {
          _isLoading = false;
          _errorMessage = 'Server error: ${response.statusCode}';
        });
      }
    } catch (e) {
      if (!mounted) return;

      setState(() {
        _isLoading = false;
        _errorMessage = 'Unable to connect to database server.';
      });
    }
  }

  // =========================================
  // SEARCH AND CATEGORY FILTER
  // =========================================
  List<Map<String, dynamic>> get _filteredProducts {
    return globalProducts.where((p) {
      final matchesSearch =
          _searchQuery.isEmpty ||
          p['title'].toString().toLowerCase().contains(
            _searchQuery.toLowerCase(),
          ) ||
          p['sku'].toString().toLowerCase().contains(
            _searchQuery.toLowerCase(),
          );

      final matchesCategory =
          _selectedCategory == 'ALL PRODUCTS' ||
          p['category'] == _selectedCategory;

      return matchesSearch && matchesCategory;
    }).toList();
  }

  // =========================================
  // ADD PRODUCT
  // =========================================
  void _openAddProduct() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const AddProductPage()),
    ).then((_) {
      if (mounted) {
        fetchProducts();
      }
    });
  }

  // PRODUCT ACTIONS
  Future<Map<String, dynamic>?> _productAction(
    String action,
    int productId, {
    Map<String, dynamic>? extra,
  }) async {
    try {
      final response = await http.post(
        Uri.parse('http://10.223.145.201/cashfree_api/product_action.php'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'action': action,
          'product_id': productId,
          ...?extra,
        }),
      );

      final decoded = jsonDecode(response.body);

      if (response.statusCode == 200 &&
          decoded is Map &&
          decoded['success'] == true) {
        return Map<String, dynamic>.from(decoded);
      }

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(decoded['message']?.toString() ?? 'Action failed'),
          ),
        );
      }
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Unable to connect to server')),
        );
      }
    }

    return null;
  }

  Future<void> _viewProduct(int productId) async {
    final result = await _productAction('view', productId);
    if (result == null || !mounted) return;

    final p = Map<String, dynamic>.from(result['data'] ?? {});

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(p['title']?.toString() ?? 'Product Details'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if ((p['image_url']?.toString() ?? '').isNotEmpty)
                Image.network(
                  p['image_url'].toString(),
                  height: 140,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => const SizedBox.shrink(),
                ),
              const SizedBox(height: 10),
              _detailRow('Product ID', p['product_id']),
              _detailRow('Subtitle', p['subtitle']),
              _detailRow('Price', '₹${p['price']}'),
              _detailRow('MRP', p['mrp']),
              _detailRow('Stock', p['stock']),
              _detailRow('Size', p['size']),
              _detailRow('Category ID', p['category_id']),
              _detailRow('Tag', p['tag']),
              _detailRow('Rating', p['rating']),
              _detailRow('Description', p['description']),
              _detailRow('Overview', p['overview']),
              _detailRow('Ingredients', p['ingredients']),
              _detailRow('How to use', p['how_to_use']),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('CLOSE'),
          ),
        ],
      ),
    );
  }

  Widget _detailRow(String label, dynamic value) {
    final val = value?.toString() ?? '';
    if (val.isEmpty || val == 'null') return const SizedBox.shrink();

    return Padding(
      padding: const EdgeInsets.only(bottom: 7),
      child: RichText(
        text: TextSpan(
          style: const TextStyle(color: Color(0xFF0A1F33), fontSize: 13),
          children: [
            TextSpan(
              text: "$label: ",
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            TextSpan(text: val),
          ],
        ),
      ),
    );
  }

  Future<void> _editProduct(int productId) async {
    final result = await _productAction('view', productId);
    if (result == null || !mounted) return;

    final p = Map<String, dynamic>.from(result['data'] ?? {});

    final titleCtrl = TextEditingController(text: p['title']?.toString() ?? '');
    final descCtrl = TextEditingController(
      text: p['description']?.toString() ?? '',
    );
    final priceCtrl = TextEditingController(text: p['price']?.toString() ?? '');
    final stockCtrl = TextEditingController(
      text: p['stock']?.toString() ?? '0',
    );
    final imageCtrl = TextEditingController(
      text: p['image_url']?.toString() ?? '',
    );

    final formKey = GlobalKey<FormState>();

    final save = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Edit Product'),
        content: SizedBox(
          width: 420,
          child: SingleChildScrollView(
            child: Form(
              key: formKey,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  _editField(titleCtrl, 'Product Name', requiredField: true),
                  _editField(descCtrl, 'Description', maxLines: 3),
                  _editField(
                    priceCtrl,
                    'Price',
                    keyboardType: TextInputType.number,
                    requiredField: true,
                  ),
                  _editField(
                    stockCtrl,
                    'Stock',
                    keyboardType: TextInputType.number,
                    requiredField: true,
                  ),
                  _editField(imageCtrl, 'Image URL'),
                ],
              ),
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('CANCEL'),
          ),
          ElevatedButton(
            onPressed: () {
              if (formKey.currentState!.validate()) {
                Navigator.pop(ctx, true);
              }
            },
            child: const Text('SAVE'),
          ),
        ],
      ),
    );

    if (save == true && mounted) {
      final price = double.tryParse(priceCtrl.text.trim());
      final stock = int.tryParse(stockCtrl.text.trim());

      if (price == null || stock == null || price <= 0 || stock < 0) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Enter valid price and stock')),
        );
      } else {
        final updated = await _productAction(
          'edit',
          productId,
          extra: {
            'title': titleCtrl.text.trim(),
            'description': descCtrl.text.trim(),
            'price': price,
            'stock': stock,
            'image_url': imageCtrl.text.trim(),
          },
        );

        if (updated != null) {
          if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(
                  updated['message']?.toString() ?? 'Product updated',
                ),
              ),
            );
          }
          await fetchProducts();
        }
      }
    }

    titleCtrl.dispose();
    descCtrl.dispose();
    priceCtrl.dispose();
    stockCtrl.dispose();
    imageCtrl.dispose();
  }

  Widget _editField(
    TextEditingController controller,
    String label, {
    int maxLines = 1,
    TextInputType? keyboardType,
    bool requiredField = false,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: TextFormField(
        controller: controller,
        maxLines: maxLines,
        keyboardType: keyboardType,
        decoration: InputDecoration(
          labelText: label,
          border: const OutlineInputBorder(),
        ),
        validator: requiredField
            ? (v) => (v == null || v.trim().isEmpty) ? 'Required' : null
            : null,
      ),
    );
  }

  Future<void> _deleteProduct(int productId, String title) async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Delete Product?'),
        content: Text('Delete "$title" from catalog?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('CANCEL'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              foregroundColor: Colors.white,
            ),
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('DELETE'),
          ),
        ],
      ),
    );

    if (confirm != true || !mounted) return;

    final result = await _productAction('delete', productId);

    if (result != null) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(result['message']?.toString() ?? 'Product deleted'),
          ),
        );
      }
      await fetchProducts();
    }
  }

  // =========================================
  // BUILD
  // =========================================
  @override
  Widget build(BuildContext context) {
    final filtered = _filteredProducts;

    return Scaffold(
      backgroundColor: const Color(0xFFF7F8FA),
      drawer: _buildDrawer(context),
      body: SafeArea(
        child: Column(
          children: [
            _buildAppBar(context),
            if (_showSearchBar) _buildSearchBar(),
            _buildCategoryChips(),
            Expanded(
              child: _isLoading
                  ? const Center(
                      child: CircularProgressIndicator(
                        color: Color(0xFF4A7C59),
                      ),
                    )
                  : _errorMessage.isNotEmpty
                  ? Center(
                      child: Padding(
                        padding: const EdgeInsets.all(24),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(
                              Icons.wifi_off,
                              size: 40,
                              color: Color(0xFF7A8A9A),
                            ),
                            const SizedBox(height: 12),
                            Text(
                              _errorMessage,
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                color: Color(0xFF7A8A9A),
                                fontSize: 14,
                              ),
                            ),
                            const SizedBox(height: 16),
                            ElevatedButton(
                              onPressed: fetchProducts,
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xFF0A1F33),
                                foregroundColor: Colors.white,
                              ),
                              child: const Text('RETRY'),
                            ),
                          ],
                        ),
                      ),
                    )
                  : filtered.isEmpty
                  ? const Center(
                      child: Text(
                        'No products found',
                        style: TextStyle(
                          color: Color(0xFF7A8A9A),
                          fontSize: 14,
                        ),
                      ),
                    )
                  : ListView(
                      padding: const EdgeInsets.fromLTRB(16, 12, 16, 100),
                      children: filtered
                          .map(
                            (p) => _buildProductCard(
                              productId:
                                  int.tryParse(
                                    p['product_id']?.toString() ?? '0',
                                  ) ??
                                  0,
                              imagePath: p['imagePath']?.toString() ?? '',
                              imageBytes: p['imageBytes'],
                              title: p['title']?.toString() ?? '',
                              status: p['status']?.toString() ?? '',
                              statusColor: p['statusColor'] as Color,
                              sku: p['sku']?.toString() ?? '',
                              price: p['price']?.toString() ?? '',
                              inventoryLabel:
                                  p['inventoryLabel']?.toString() ?? '',
                              inventoryValue:
                                  p['inventoryValue']?.toString() ?? '',
                              inventoryColor: p['inventoryColor'] as Color,
                              isLowStock: p['isLowStock'] ?? false,
                            ),
                          )
                          .toList(),
                    ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _openAddProduct,
        backgroundColor: const Color(0xFF0A1F33),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: const Icon(Icons.add, color: Colors.white),
      ),
      bottomNavigationBar: _buildBottomNav(context),
    );
  }

  // =========================================
  // DRAWER
  // =========================================
  Widget _buildDrawer(BuildContext context) {
    return Drawer(
      backgroundColor: Colors.white,
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              color: const Color(0xFF0A1F33),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    height: 50,
                    width: 50,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: Image.asset(
                        'assets/images/logo.png',
                        fit: BoxFit.contain,
                        errorBuilder: (c, e, s) => const Icon(
                          Icons.spa,
                          color: Color(0xFF0A1F33),
                          size: 26,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'CuteKaya',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    'Admin Panel',
                    style: TextStyle(fontSize: 11, color: Colors.white70),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 10),

            // DASHBOARD
            _drawerItem(Icons.dashboard, 'Dashboard', false, () {
              Navigator.pop(context);
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const DashboardPage()),
              );
            }),

            // PRODUCTS
            _drawerItem(Icons.inventory_2_outlined, 'Products', true, () {
              Navigator.pop(context);
            }),

            // ORDERS
            _drawerItem(Icons.shopping_bag_outlined, 'Orders', false, () {
              Navigator.pop(context);
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const ManageOrdersPage(),
                ),
              );
            }),

            // CUSTOMERS
            _drawerItem(Icons.people_outline, 'Customers', false, () {
              Navigator.pop(context);
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const ManageCustomerPage(),
                ),
              );
            }),

            // NOTIFICATIONS
            _drawerItem(Icons.notifications_none, 'Notifications', false, () {
              Navigator.pop(context);
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const NotificationPage(),
                ),
              );
            }),

            // COUPONS
            _drawerItem(Icons.local_offer_outlined, 'Coupons', false, () {
              Navigator.pop(context);
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const MarketingCouponsPage(),
                ),
              );
            }),

            // REVIEWS
            _drawerItem(Icons.star_outline_rounded, 'Reviews', false, () {
              Navigator.pop(context);
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const CustomerReviewsPage(),
                ),
              );
            }),

            // PROFILE
            _drawerItem(Icons.person_outline, 'Profile', false, () {
              Navigator.pop(context);
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const ProfilePage()),
              );
            }),

            const Spacer(),
            const Divider(height: 1),

            // LOGOUT
            _drawerItem(Icons.logout, 'Logout', false, () async {
              Navigator.pop(context);

              final prefs = await SharedPreferences.getInstance();
              await prefs.remove('admin_id');

              if (!mounted) return;

              Navigator.pushNamedAndRemoveUntil(
                context,
                '/select_role',
                (route) => false,
              );
            }),

            const SizedBox(height: 10),
          ],
        ),
      ),
    );
  }

  Widget _drawerItem(
    IconData icon,
    String title,
    bool active,
    VoidCallback onTap,
  ) {
    return ListTile(
      onTap: onTap,
      leading: Icon(
        icon,
        color: active ? const Color(0xFF4A7C59) : const Color(0xFF7A8A9A),
        size: 22,
      ),
      title: Text(
        title,
        style: TextStyle(
          fontSize: 14,
          fontWeight: active ? FontWeight.bold : FontWeight.w500,
          color: active ? const Color(0xFF4A7C59) : const Color(0xFF0A1F33),
        ),
      ),
      trailing: active
          ? Container(
              height: 6,
              width: 6,
              decoration: const BoxDecoration(
                color: Color(0xFF4A7C59),
                shape: BoxShape.circle,
              ),
            )
          : null,
    );
  }

  // =========================================
  // SEARCH BAR
  // =========================================
  Widget _buildSearchBar() {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
      child: Container(
        decoration: BoxDecoration(
          color: const Color(0xFFF5F7FA),
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: const Color(0xFFE8ECF0)),
        ),
        child: TextField(
          controller: _searchCtrl,
          autofocus: true,
          onChanged: (value) {
            setState(() => _searchQuery = value);
          },
          decoration: const InputDecoration(
            hintText: 'Search Inventory...',
            hintStyle: TextStyle(color: Color(0xFF9EADBC), fontSize: 13),
            prefixIcon: Icon(Icons.search, color: Color(0xFF7A8A9A), size: 20),
            border: InputBorder.none,
            contentPadding: EdgeInsets.symmetric(vertical: 14),
          ),
        ),
      ),
    );
  }

  // =========================================
  // APP BAR
  // =========================================
  Widget _buildAppBar(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      color: Colors.white,
      child: Row(
        children: [
          Builder(
            builder: (context) => GestureDetector(
              onTap: () => Scaffold.of(context).openDrawer(),
              child: const Icon(Icons.menu, color: Color(0xFF0A1F33), size: 24),
            ),
          ),
          const SizedBox(width: 12),
          SizedBox(
            height: 32,
            width: 32,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(6),
              child: Image.asset(
                'assets/images/logo.png',
                fit: BoxFit.contain,
                errorBuilder: (c, e, s) => Container(
                  color: const Color(0xFF0A1F33),
                  child: const Icon(Icons.spa, color: Colors.white, size: 16),
                ),
              ),
            ),
          ),
          const SizedBox(width: 10),
          const Text(
            'CuteKaya',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Color(0xFF0A1F33),
            ),
          ),
          const Spacer(),
          GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const NotificationPage(),
                ),
              );
            },
            child: const Icon(
              Icons.notifications_none,
              color: Color(0xFF0A1F33),
              size: 24,
            ),
          ),
          const SizedBox(width: 14),
          GestureDetector(
            onTap: () {
              setState(() {
                _showSearchBar = !_showSearchBar;
                if (!_showSearchBar) {
                  _searchQuery = '';
                  _searchCtrl.clear();
                }
              });
            },
            child: Icon(
              _showSearchBar ? Icons.close : Icons.search,
              color: const Color(0xFF0A1F33),
              size: 24,
            ),
          ),
        ],
      ),
    );
  }

  // =========================================
  // CATEGORY CHIPS
  // =========================================
  Widget _buildCategoryChips() {
    final chips = ['ALL PRODUCTS', 'INDOOR', 'SUCCULENTS', 'FLOWERING'];

    return Container(
      color: Colors.white,
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: chips.map((c) {
            final isActive = _selectedCategory == c;

            return Padding(
              padding: EdgeInsets.only(right: c == chips.last ? 0 : 8),
              child: GestureDetector(
                onTap: () => setState(() => _selectedCategory = c),
                child: _chip(c, isActive),
              ),
            );
          }).toList(),
        ),
      ),
    );
  }

  Widget _chip(String text, bool active) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: active ? const Color(0xFF0A1F33) : Colors.transparent,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: active ? const Color(0xFF0A1F33) : const Color(0xFFD8DEE5),
        ),
      ),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w600,
          letterSpacing: 0.8,
          color: active ? Colors.white : const Color(0xFF7A8A9A),
        ),
      ),
    );
  }

  // =========================================
  // PRODUCT CARD
  // =========================================
  Widget _buildProductCard({
    required int productId,
    required String imagePath,
    Uint8List? imageBytes,
    required String title,
    required String status,
    required Color statusColor,
    required String sku,
    required String price,
    required String inventoryLabel,
    required String inventoryValue,
    required Color inventoryColor,
    bool isLowStock = false,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isLowStock
              ? const Color(0xFFE53935).withOpacity(0.3)
              : const Color(0xFFEEEEEE),
          width: isLowStock ? 1.5 : 1,
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: imageBytes != null
                ? Image.memory(
                    imageBytes,
                    height: 64,
                    width: 64,
                    fit: BoxFit.cover,
                  )
                : imagePath.startsWith('http')
                ? Image.network(
                    imagePath,
                    height: 64,
                    width: 64,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return _imageFallback();
                    },
                  )
                : Image.asset(
                    imagePath,
                    height: 64,
                    width: 64,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return _imageFallback();
                    },
                  ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        title,
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF0A1F33),
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    PopupMenuButton<String>(
                      icon: const Icon(
                        Icons.more_vert,
                        color: Color(0xFFB0BEC5),
                        size: 18,
                      ),
                      onSelected: (value) {
                        if (value == 'view') _viewProduct(productId);
                        if (value == 'edit') _editProduct(productId);
                        if (value == 'delete') _deleteProduct(productId, title);
                      },
                      itemBuilder: (context) => const [
                        PopupMenuItem(value: 'view', child: Text('View')),
                        PopupMenuItem(value: 'edit', child: Text('Edit')),
                        PopupMenuItem(
                          value: 'delete',
                          child: Text(
                            'Delete',
                            style: TextStyle(color: Colors.red),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 6,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: statusColor.withOpacity(0.12),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        status,
                        style: TextStyle(
                          fontSize: 9,
                          fontWeight: FontWeight.bold,
                          color: statusColor,
                          letterSpacing: 0.5,
                        ),
                      ),
                    ),
                    const SizedBox(width: 6),
                    Flexible(
                      child: Text(
                        sku,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 10,
                          color: Color(0xFF9EADBC),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      price,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF0A1F33),
                      ),
                    ),
                    const Spacer(),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          inventoryLabel,
                          style: const TextStyle(
                            fontSize: 9,
                            color: Color(0xFF9EADBC),
                            letterSpacing: 0.5,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          inventoryValue,
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                            color: inventoryColor,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _imageFallback() {
    return Container(
      height: 64,
      width: 64,
      decoration: BoxDecoration(
        color: const Color(0xFFF1E4D6),
        borderRadius: BorderRadius.circular(8),
      ),
      child: const Icon(Icons.spa, color: Colors.white, size: 28),
    );
  }

  // =========================================
  // BOTTOM NAVIGATION
  // =========================================
  Widget _buildBottomNav(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 8),
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(top: BorderSide(color: Color(0xFFEEEEEE))),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _navItem(
            icon: Icons.grid_view_rounded,
            label: 'Dashboard',
            active: false,
            onTap: () => Navigator.pop(context),
          ),
          _navItem(
            icon: Icons.inventory_2_outlined,
            label: 'Products',
            active: true,
            onTap: () {},
          ),
          _navItem(
            icon: Icons.shopping_bag_outlined,
            label: 'Orders',
            active: false,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const ManageOrdersPage(),
                ),
              );
            },
          ),
          _navItem(
            icon: Icons.people_outline,
            label: 'Customers',
            active: false,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const ManageCustomerPage(),
                ),
              );
            },
          ),
          _navItem(
            icon: Icons.person_outline,
            label: 'Profile',
            active: false,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const ProfilePage()),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _navItem({
    required IconData icon,
    required String label,
    required bool active,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (active)
              Container(
                height: 32,
                width: 32,
                decoration: BoxDecoration(
                  color: const Color(0xFF4A7C59),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(icon, color: Colors.white, size: 18),
              )
            else
              SizedBox(
                height: 32,
                width: 32,
                child: Icon(icon, color: const Color(0xFF7A8A9A), size: 22),
              ),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(
                fontSize: 11,
                fontWeight: active ? FontWeight.bold : FontWeight.w500,
                color: active
                    ? const Color(0xFF4A7C59)
                    : const Color(0xFF7A8A9A),
              ),
            ),
            if (active) ...[
              const SizedBox(height: 3),
              Container(
                height: 4,
                width: 4,
                decoration: const BoxDecoration(
                  color: Color(0xFF4A7C59),
                  shape: BoxShape.circle,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
