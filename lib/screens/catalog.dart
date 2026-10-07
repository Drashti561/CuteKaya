import 'package:flutter/material.dart';
import 'dart:typed_data';
import 'dashboard.dart';
import 'add_product.dart';
import 'notification.dart';
import 'manage_orders.dart';
import 'manage_customer.dart';
import 'profile.dart';

// ✅ SHARED PRODUCTS LIST
final List<Map<String, dynamic>> globalProducts = [
  {
    'imagePath': 'assets/monstera_deliciosa.jpeg',
    'imageBytes': null,
    'title': 'Monstera Deliciosa',
    'status': 'IN STOCK',
    'statusColor': const Color(0xFF4CAF50),
    'sku': 'SKU: MON-001',
    'price': '₹450.00',
    'inventoryLabel': 'INVENTORY',
    'inventoryValue': '124 units',
    'inventoryColor': const Color(0xFF0A1F33),
    'isLowStock': false,
    'category': 'INDOOR',
  },
  {
    'imagePath': 'assets/ruby_rubber_tree.jpeg',
    'imageBytes': null,
    'title': 'Ruby Rubber Tree',
    'status': 'LOW STOCK',
    'statusColor': const Color(0xFFE53935),
    'sku': 'SKU: RUB-002',
    'price': '₹380.00',
    'inventoryLabel': 'CRITICAL',
    'inventoryValue': '4 units',
    'inventoryColor': const Color(0xFFE53935),
    'isLowStock': true,
    'category': 'INDOOR',
  },
  {
    'imagePath': 'assets/calathea_orbifolia.jpeg',
    'imageBytes': null,
    'title': 'Calathea Orbifolia',
    'status': 'OUT OF STOCK',
    'statusColor': const Color(0xFF9E9E9E),
    'sku': 'SKU: CAL-404',
    'price': '₹520.00',
    'inventoryLabel': 'INVENTORY',
    'inventoryValue': '0 units',
    'inventoryColor': const Color(0xFF7A8A9A),
    'isLowStock': false,
    'category': 'INDOOR',
  },
  {
    'imagePath': 'assets/blue_star_schefflera.jpeg',
    'imageBytes': null,
    'title': 'Blue Star Schefflera',
    'status': 'IN STOCK',
    'statusColor': const Color(0xFF4CAF50),
    'sku': 'SKU: SCE-291',
    'price': '₹380.00',
    'inventoryLabel': 'INVENTORY',
    'inventoryValue': '67 units',
    'inventoryColor': const Color(0xFF0A1F33),
    'isLowStock': false,
    'category': 'SUCCULENTS',
  },
  {
    'imagePath': 'assets/laurentii_snake_plant.jpeg',
    'imageBytes': null,
    'title': 'Laurentii Snake Plant',
    'status': 'IN STOCK',
    'statusColor': const Color(0xFF4CAF50),
    'sku': 'SKU: SNK-112',
    'price': '₹290.00',
    'inventoryLabel': 'INVENTORY',
    'inventoryValue': '99 units',
    'inventoryColor': const Color(0xFF0A1F33),
    'isLowStock': false,
    'category': 'SUCCULENTS',
  },
];

class CatalogPage extends StatefulWidget {
  const CatalogPage({super.key});

  @override
  State<CatalogPage> createState() => _CatalogPageState();
}

class _CatalogPageState extends State<CatalogPage> {
  String _searchQuery = '';
  String _selectedCategory = 'ALL PRODUCTS';
  bool _showSearchBar = false;
  final TextEditingController _searchCtrl = TextEditingController();

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  List<Map<String, dynamic>> get _filteredProducts {
    return globalProducts.where((p) {
      final matchesSearch = _searchQuery.isEmpty ||
          p['title'].toString().toLowerCase().contains(
                _searchQuery.toLowerCase(),
              ) ||
          p['sku'].toString().toLowerCase().contains(
                _searchQuery.toLowerCase(),
              );
      final matchesCategory = _selectedCategory == 'ALL PRODUCTS' ||
          p['category'] == _selectedCategory;
      return matchesSearch && matchesCategory;
    }).toList();
  }

  void _openAddProduct() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const AddProductPage()),
    ).then((_) {
      if (mounted) setState(() {});
    });
  }

  @override
  Widget build(BuildContext context) {
    final filtered = _filteredProducts;

    return Scaffold(
      backgroundColor: const Color(0xFFF7F8FA),
      // ✅ DRAWER
      drawer: _buildDrawer(context),
      body: SafeArea(
        child: Column(
          children: [
            _buildAppBar(context),
            if (_showSearchBar) _buildSearchBar(),
            _buildCategoryChips(),
            Expanded(
              child: filtered.isEmpty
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
                      padding:
                          const EdgeInsets.fromLTRB(16, 12, 16, 100),
                      children: filtered
                          .map((p) => _buildProductCard(
                                imagePath: p['imagePath'],
                                imageBytes: p['imageBytes'],
                                title: p['title'],
                                status: p['status'],
                                statusColor: p['statusColor'],
                                sku: p['sku'],
                                price: p['price'],
                                inventoryLabel: p['inventoryLabel'],
                                inventoryValue: p['inventoryValue'],
                                inventoryColor: p['inventoryColor'],
                                isLowStock: p['isLowStock'],
                              ))
                          .toList(),
                    ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _openAddProduct,
        backgroundColor: const Color(0xFF0A1F33),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        child: const Icon(Icons.add, color: Colors.white),
      ),
      bottomNavigationBar: _buildBottomNav(context),
    );
  }

  // ═════════════════════════════════════════════
  // ✅ DRAWER (Dashboard jemvu)
  // ═════════════════════════════════════════════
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
                        'assets/CuteKaya_Logo.jpeg',
                        fit: BoxFit.cover,
                        errorBuilder: (c, e, s) => const Icon(Icons.spa,
                            color: Color(0xFF0A1F33), size: 26),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  const Text('CuteKaya',
                      style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.white)),
                  const SizedBox(height: 4),
                  const Text('Admin Panel',
                      style: TextStyle(
                          fontSize: 11, color: Colors.white70)),
                ],
              ),
            ),
            const SizedBox(height: 10),
            _drawerItem(Icons.dashboard, 'Dashboard', false, () {
              Navigator.pop(context);
              Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (context) => const DashboardPage()),
              );
            }),
            _drawerItem(Icons.inventory_2_outlined, 'Products', true, () {
              Navigator.pop(context);
            }),
            _drawerItem(Icons.shopping_bag_outlined, 'Orders', false, () {
              Navigator.pop(context);
              Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (context) => const ManageOrdersPage()),
              );
            }),
            _drawerItem(Icons.people_outline, 'Customers', false, () {
              Navigator.pop(context);
              Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (context) => const ManageCustomerPage()),
              );
            }),
            _drawerItem(Icons.notifications_none, 'Notifications', false, () {
              Navigator.pop(context);
              Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (context) => const NotificationPage()),
              );
            }),
            _drawerItem(Icons.person_outline, 'Profile', false, () {
              Navigator.pop(context);
              Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (context) => const ProfilePage()),
              );
            }),
          ],
        ),
      ),
    );
  }

  Widget _drawerItem(IconData icon, String title, bool active,
      VoidCallback onTap) {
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
          color: active
              ? const Color(0xFF4A7C59)
              : const Color(0xFF0A1F33),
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

  // ✅ SEARCH BAR (toggle)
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
            hintStyle: TextStyle(
              color: Color(0xFF9EADBC),
              fontSize: 13,
            ),
            prefixIcon: Icon(
              Icons.search,
              color: Color(0xFF7A8A9A),
              size: 20,
            ),
            border: InputBorder.none,
            contentPadding: EdgeInsets.symmetric(vertical: 14),
          ),
        ),
      ),
    );
  }

  // ✅ APP BAR (Dashboard jemvu)
  Widget _buildAppBar(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      color: Colors.white,
      child: Row(
        children: [
          // ✅ MENU → Drawer
          Builder(
            builder: (context) => GestureDetector(
              onTap: () => Scaffold.of(context).openDrawer(),
              child: const Icon(Icons.menu,
                  color: Color(0xFF0A1F33), size: 24),
            ),
          ),
          const SizedBox(width: 12),
          Container(
            height: 32,
            width: 32,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(6),
              child: Image.asset(
                'assets/CuteKaya_Logo.jpeg',
                fit: BoxFit.cover,
                errorBuilder: (c, e, s) => Container(
                  color: const Color(0xFF0A1F33),
                  child: const Icon(Icons.spa,
                      color: Colors.white, size: 16),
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

          // ✅ NOTIFICATION → Page
          GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (context) => const NotificationPage()),
              );
            },
            child: const Icon(Icons.notifications_none,
                color: Color(0xFF0A1F33), size: 24),
          ),
          const SizedBox(width: 14),

          // ✅ SEARCH → Toggle
          GestureDetector(
            onTap: () {
              setState(() => _showSearchBar = !_showSearchBar);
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
          color:
              active ? const Color(0xFF0A1F33) : const Color(0xFFD8DEE5),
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

  Widget _buildProductCard({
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
                ? Image.memory(imageBytes,
                    height: 64, width: 64, fit: BoxFit.cover)
                : Image.asset(
                    imagePath,
                    height: 64,
                    width: 64,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        height: 64,
                        width: 64,
                        decoration: BoxDecoration(
                          color: const Color(0xFFF1E4D6),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Icon(Icons.spa,
                            color: Colors.white, size: 28),
                      );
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
                    const Icon(Icons.more_vert,
                        color: Color(0xFFB0BEC5), size: 18),
                  ],
                ),
                const SizedBox(height: 6),
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 6, vertical: 2),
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
                    Text(
                      sku,
                      style: const TextStyle(
                        fontSize: 10,
                        color: Color(0xFF9EADBC),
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

  // ✅ BOTTOM NAV (Dashboard jemvu green square style)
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
            icon: Icons.layers_outlined,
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
                    builder: (context) => const ManageOrdersPage()),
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
                    builder: (context) => const ManageCustomerPage()),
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
                MaterialPageRoute(
                    builder: (context) => const ProfilePage()),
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
                child: Icon(
                  icon,
                  color: const Color(0xFF7A8A9A),
                  size: 22,
                ),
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