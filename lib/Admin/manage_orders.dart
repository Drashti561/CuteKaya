import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import 'dashboard.dart';
import 'catalog.dart';
import 'notification.dart';
import 'manage_customer.dart';
import 'profile.dart';
import 'marketing_coupons.dart';
import 'customer_reviews.dart';

class ManageOrdersPage extends StatefulWidget {
  const ManageOrdersPage({super.key});

  @override
  State<ManageOrdersPage> createState() => _ManageOrdersPageState();
}

class _ManageOrdersPageState extends State<ManageOrdersPage> {
  static const String baseUrl = 'http://10.223.145.201/cashfree_api/';

  static const Color navy = Color(0xFF0A1F33);
  static const Color green = Color(0xFF4A7C59);
  static const Color bg = Color(0xFFF7F8FA);

  String _selectedFilter = "ALL";
  String _searchQuery = "";
  bool _showSearchBar = false;
  bool _isLoading = true;

  final TextEditingController _searchCtrl = TextEditingController();

  List<Map<String, dynamic>> _orders = [];

  final List<String> _filters = [
    'ALL',
    'PENDING',
    'PROCESSING',
    'SHIPPED',
    'DELIVERED',
    'CANCELLED',
  ];

  @override
  void initState() {
    super.initState();
    fetchOrders();
  }

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  // FETCH ORDERS
  Future<void> fetchOrders() async {
    if (mounted) {
      setState(() => _isLoading = true);
    }

    try {
      final response = await http.get(Uri.parse('${baseUrl}get_orders.php'));

      if (response.statusCode == 200) {
        final result = jsonDecode(response.body);

        if (result['success'] == true) {
          final List data = result['data'] ?? [];

          if (!mounted) return;

          setState(() {
            _orders = data.map<Map<String, dynamic>>((item) {
              return Map<String, dynamic>.from(item);
            }).toList();

            _isLoading = false;
          });
        } else {
          throw Exception(result['message'] ?? 'Failed to load orders');
        }
      } else {
        throw Exception('Server error ${response.statusCode}');
      }
    } catch (e) {
      if (!mounted) return;

      setState(() => _isLoading = false);

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Orders load failed: $e'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  // FILTER ORDERS
  List<Map<String, dynamic>> get _filteredOrders {
    return _orders.where((order) {
      final status = (order['display_status'] ?? '').toString().toUpperCase();

      final matchesFilter =
          _selectedFilter == 'ALL' || status == _selectedFilter;

      final orderNumber = (order['order_number'] ?? '')
          .toString()
          .toLowerCase();

      final customerName = (order['customer_name'] ?? '')
          .toString()
          .toLowerCase();

      final matchesSearch =
          orderNumber.contains(_searchQuery.toLowerCase()) ||
          customerName.contains(_searchQuery.toLowerCase());

      return matchesFilter && matchesSearch;
    }).toList();
  }

  // STATUS COLOR
  Color _statusColor(String status) {
    switch (status.toUpperCase()) {
      case 'PENDING':
        return Colors.orange;
      case 'PROCESSING':
        return green;
      case 'SHIPPED':
        return Colors.blue;
      case 'DELIVERED':
        return Colors.teal;
      case 'CANCELLED':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  // DATE FORMAT
  String _formatDate(dynamic value) {
    if (value == null || value.toString().isEmpty) {
      return 'N/A';
    }

    try {
      final date = DateTime.parse(value.toString());

      return '${date.day.toString().padLeft(2, '0')}/'
          '${date.month.toString().padLeft(2, '0')}/'
          '${date.year}';
    } catch (_) {
      return value.toString();
    }
  }

  // NAVIGATION
  void _navigateTo(int index) {
    Widget page;

    switch (index) {
      case 0:
        page = const DashboardPage();
        break;
      case 1:
        page = const CatalogPage();
        break;
      case 2:
        page = const ManageOrdersPage();
        break;
      case 3:
        page = const ManageCustomerPage();
        break;
      case 4:
        page = const ProfilePage();
        break;
      default:
        page = const DashboardPage();
    }

    Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => page));
  }

  // NOTIFICATIONS
  void _openNotifications() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const NotificationPage()),
    );
  }

  // COUPONS
  void _openCoupons() {
    Navigator.pop(context);

    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const MarketingCouponsPage()),
    );
  }

  // REVIEWS
  void _openReviews() {
    Navigator.pop(context);

    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const CustomerReviewsPage()),
    );
  }

  // LOGOUT
  Future<void> _logout() async {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Logout'),
        content: const Text('Are you sure you want to logout?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () async {
              Navigator.pop(dialogContext);

              final prefs = await SharedPreferences.getInstance();
              await prefs.remove('admin_id');

              if (!mounted) return;

              Navigator.pushNamedAndRemoveUntil(
                context,
                '/select_role',
                (route) => false,
              );
            },
            child: const Text('Logout', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  // DRAWER ITEM
  Widget _drawerItem(
    IconData icon,
    String title,
    int index, {
    bool selected = false,
  }) {
    return ListTile(
      dense: true,
      visualDensity: const VisualDensity(vertical: -2),
      leading: Icon(icon, color: selected ? green : navy, size: 21),
      title: Text(
        title,
        style: TextStyle(
          fontSize: 13,
          color: selected ? green : navy,
          fontWeight: selected ? FontWeight.bold : FontWeight.w500,
        ),
      ),
      selected: selected,
      selectedTileColor: green.withOpacity(0.08),
      onTap: () {
        Navigator.pop(context);

        if (!selected) {
          _navigateTo(index);
        }
      },
    );
  }

  // DRAWER - DASHBOARD STYLE
  // DRAWER - DASHBOARD STYLE
  Widget _buildDrawer() {
    return Drawer(
      backgroundColor: Colors.white,
      child: SafeArea(
        child: Column(
          children: [
            // DRAWER HEADER
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              color: navy,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    height: 58,
                    width: 58,
                    padding: const EdgeInsets.all(5),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Image.asset(
                      'assets/images/logo.png',
                      fit: BoxFit.contain,
                      errorBuilder: (_, __, ___) =>
                          const Icon(Icons.spa, color: navy, size: 32),
                    ),
                  ),

                  const SizedBox(height: 12),

                  const Text(
                    'CuteKaya',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 3),

                  const Text(
                    'Admin Panel',
                    style: TextStyle(color: Colors.white70, fontSize: 11),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 8),

            // DASHBOARD
            _drawerItem(Icons.dashboard_outlined, 'Dashboard', 0),

            // PRODUCTS
            _drawerItem(Icons.inventory_2_outlined, 'Products', 1),

            // ORDERS
            _drawerItem(
              Icons.shopping_bag_outlined,
              'Orders',
              2,
              selected: true,
            ),

            // CUSTOMERS
            _drawerItem(Icons.people_outline, 'Customers', 3),

            // NOTIFICATIONS
            ListTile(
              dense: true,
              visualDensity: const VisualDensity(vertical: -2),
              leading: const Icon(
                Icons.notifications_none,
                color: navy,
                size: 21,
              ),
              title: const Text(
                'Notifications',
                style: TextStyle(color: navy, fontSize: 13),
              ),
              onTap: () {
                Navigator.pop(context);
                _openNotifications();
              },
            ),

            // COUPONS
            ListTile(
              dense: true,
              visualDensity: const VisualDensity(vertical: -2),
              leading: const Icon(
                Icons.local_offer_outlined,
                color: navy,
                size: 21,
              ),
              title: const Text(
                'Coupons',
                style: TextStyle(color: navy, fontSize: 13),
              ),
              onTap: _openCoupons,
            ),

            // REVIEWS
            ListTile(
              dense: true,
              visualDensity: const VisualDensity(vertical: -2),
              leading: const Icon(
                Icons.star_outline_rounded,
                color: navy,
                size: 21,
              ),
              title: const Text(
                'Reviews',
                style: TextStyle(color: navy, fontSize: 13),
              ),
              onTap: _openReviews,
            ),

            // PROFILE
            _drawerItem(Icons.person_outline, 'Profile', 4),

            const Spacer(),

            const Divider(height: 1),

            // LOGOUT
            ListTile(
              dense: true,
              leading: const Icon(Icons.logout, color: Colors.red, size: 21),
              title: const Text(
                'Logout',
                style: TextStyle(color: Colors.red, fontSize: 13),
              ),
              onTap: _logout,
            ),

            const SizedBox(height: 8),
          ],
        ),
      ),
    );
  }

  // ORDER CARD
  Widget _orderCard(Map<String, dynamic> order) {
    final status = (order['display_status'] ?? 'PENDING')
        .toString()
        .toUpperCase();

    final color = _statusColor(status);

    final orderNumber = order['order_number']?.toString() ?? 'N/A';

    final customer = order['customer_name']?.toString() ?? 'Unknown Customer';

    final total =
        double.tryParse(order['total_amount']?.toString() ?? '0') ?? 0;

    final date = _formatDate(order['created_at']);

    return Container(
      margin: const EdgeInsets.only(bottom: 9),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 11),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  orderNumber,
                  style: const TextStyle(
                    color: navy,
                    fontWeight: FontWeight.bold,
                    fontSize: 13,
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.10),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  status,
                  style: TextStyle(
                    color: color,
                    fontWeight: FontWeight.bold,
                    fontSize: 9,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 9),

          Row(
            children: [
              const Icon(Icons.person_outline, color: green, size: 17),
              const SizedBox(width: 7),
              Expanded(
                child: Text(
                  customer,
                  style: const TextStyle(
                    color: navy,
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),

          const SizedBox(height: 8),

          Divider(height: 1, color: Colors.grey.shade200),

          const SizedBox(height: 8),

          Row(
            children: [
              Icon(
                Icons.calendar_today_outlined,
                size: 12,
                color: Colors.grey.shade600,
              ),
              const SizedBox(width: 5),
              Text(
                date,
                style: TextStyle(fontSize: 10, color: Colors.grey.shade600),
              ),
              const Spacer(),
              Text(
                '₹${total.toStringAsFixed(2)}',
                style: const TextStyle(
                  color: navy,
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // FILTER CHIP
  Widget _filterChip(String filter) {
    final selected = _selectedFilter == filter;

    return GestureDetector(
      onTap: () {
        setState(() => _selectedFilter = filter);
      },
      child: Container(
        margin: const EdgeInsets.only(right: 6),
        padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 8),
        decoration: BoxDecoration(
          color: selected ? navy : Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: selected ? navy : Colors.grey.shade300),
        ),
        child: Text(
          filter,
          style: TextStyle(
            fontSize: 10,
            color: selected ? Colors.white : navy,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }

  // HEADER - DASHBOARD STYLE
  // HEADER - WHITE BACKGROUND
  Widget _buildHeader() {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      child: Row(
        children: [
          Builder(
            builder: (ctx) => IconButton(
              padding: EdgeInsets.zero,
              constraints: const BoxConstraints(minWidth: 35, minHeight: 35),
              icon: const Icon(Icons.menu, color: navy, size: 23),
              onPressed: () => Scaffold.of(ctx).openDrawer(),
            ),
          ),

          const SizedBox(width: 5),

          Image.asset(
            'assets/images/logo.png',
            height: 32,
            width: 32,
            fit: BoxFit.contain,
            errorBuilder: (_, __, ___) =>
                const Icon(Icons.spa, color: navy, size: 27),
          ),

          const SizedBox(width: 8),

          const Text(
            'CuteKaya',
            style: TextStyle(
              color: navy,
              fontWeight: FontWeight.bold,
              fontSize: 17,
            ),
          ),

          const Spacer(),

          IconButton(
            visualDensity: VisualDensity.compact,
            icon: const Icon(Icons.notifications_none, color: navy, size: 22),
            onPressed: _openNotifications,
          ),

          IconButton(
            visualDensity: VisualDensity.compact,
            icon: Icon(
              _showSearchBar ? Icons.close : Icons.search,
              color: navy,
              size: 22,
            ),
            onPressed: () {
              setState(() {
                _showSearchBar = !_showSearchBar;
                _searchQuery = '';
                _searchCtrl.clear();
              });
            },
          ),
        ],
      ),
    );
  }

  // SEARCH BAR
  Widget _buildSearchBar() {
    return SizedBox(
      height: 43,
      child: TextField(
        controller: _searchCtrl,
        onChanged: (value) {
          setState(() => _searchQuery = value);
        },
        style: const TextStyle(fontSize: 12),
        decoration: InputDecoration(
          hintText: 'Search order or customer...',
          hintStyle: const TextStyle(fontSize: 11),
          prefixIcon: const Icon(Icons.search, color: green, size: 19),
          suffixIcon: IconButton(
            visualDensity: VisualDensity.compact,
            icon: const Icon(Icons.clear, size: 17),
            onPressed: () {
              _searchCtrl.clear();
              setState(() => _searchQuery = '');
            },
          ),
          filled: true,
          fillColor: Colors.white,
          contentPadding: const EdgeInsets.symmetric(horizontal: 10),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: BorderSide(color: Colors.grey.shade200),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: const BorderSide(color: green),
          ),
        ),
      ),
    );
  }

  // MAIN UI
  @override
  Widget build(BuildContext context) {
    final displayedOrders = _filteredOrders;

    return Scaffold(
      backgroundColor: bg,
      drawer: _buildDrawer(),

      body: SafeArea(
        child: Column(
          children: [
            // DASHBOARD STYLE HEADER
            _buildHeader(),

            Expanded(
              child: RefreshIndicator(
                color: green,
                onRefresh: fetchOrders,
                child: ListView(
                  padding: const EdgeInsets.fromLTRB(12, 12, 12, 8),
                  children: [
                    // TITLE
                    Row(
                      children: [
                        const Expanded(
                          child: Text(
                            'Manage Orders',
                            style: TextStyle(
                              fontSize: 21,
                              fontWeight: FontWeight.bold,
                              color: navy,
                            ),
                          ),
                        ),
                        Text(
                          '${_orders.length} TOTAL',
                          style: TextStyle(
                            fontSize: 9,
                            color: Colors.grey.shade600,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 3),

                    Text(
                      'Track and manage customer orders',
                      style: TextStyle(
                        fontSize: 11,
                        color: Colors.grey.shade600,
                      ),
                    ),

                    const SizedBox(height: 12),

                    // TOTAL ORDERS CARD
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 13,
                        vertical: 12,
                      ),
                      decoration: BoxDecoration(
                        color: navy,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(9),
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.12),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: const Icon(
                              Icons.shopping_bag_outlined,
                              color: Colors.white,
                              size: 21,
                            ),
                          ),
                          const SizedBox(width: 10),
                          const Text(
                            'TOTAL ORDERS',
                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: 10,
                              letterSpacing: 0.6,
                            ),
                          ),
                          const Spacer(),
                          Text(
                            _orders.length.toString(),
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 23,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 12),

                    // SEARCH
                    if (_showSearchBar) ...[
                      _buildSearchBar(),
                      const SizedBox(height: 12),
                    ],

                    // FILTERS
                    SizedBox(
                      height: 34,
                      child: ListView(
                        scrollDirection: Axis.horizontal,
                        children: _filters.map(_filterChip).toList(),
                      ),
                    ),

                    const SizedBox(height: 12),

                    // ORDERS
                    if (_isLoading)
                      const Padding(
                        padding: EdgeInsets.all(35),
                        child: Center(
                          child: CircularProgressIndicator(color: green),
                        ),
                      )
                    else if (displayedOrders.isEmpty)
                      Container(
                        padding: const EdgeInsets.all(25),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Column(
                          children: [
                            Icon(
                              Icons.receipt_long_outlined,
                              size: 38,
                              color: Colors.grey.shade400,
                            ),
                            const SizedBox(height: 8),
                            const Text(
                              'No orders found',
                              style: TextStyle(
                                color: navy,
                                fontWeight: FontWeight.w600,
                                fontSize: 13,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'Orders will appear here when available.',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: Colors.grey.shade600,
                                fontSize: 10,
                              ),
                            ),
                          ],
                        ),
                      )
                    else
                      ...displayedOrders.map((order) => _orderCard(order)),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),

      // BOTTOM NAVIGATION
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 2,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: green,
        unselectedItemColor: Colors.grey,
        backgroundColor: Colors.white,
        selectedFontSize: 10,
        unselectedFontSize: 9,
        iconSize: 19,
        onTap: _navigateTo,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.dashboard_outlined),
            label: 'Dashboard',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.inventory_2_outlined),
            label: 'Products',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_bag_outlined),
            label: 'Orders',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.people_outline),
            label: 'Customers',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}
