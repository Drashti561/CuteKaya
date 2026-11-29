import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import 'catalog.dart';
import 'notification.dart';
import 'manage_orders.dart';
import 'manage_customer.dart';
import 'profile.dart';
import 'marketing_coupons.dart';
import 'customer_reviews.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  static const String apiUrl =
      'http://10.223.145.201/cashfree_api/dashboard_stats.php';

  static const Color navy = Color(0xFF0A1F33);
  static const Color green = Color(0xFF4A7C59);
  static const Color bg = Color(0xFFF7F8FA);
  static const Color grey = Color(0xFF7A8A9A);

  bool _showSearchBar = false;
  bool _isLoading = true;
  String _errorMessage = '';

  final TextEditingController _searchCtrl = TextEditingController();

  double totalRevenue = 0;
  int totalOrders = 0;
  int pendingOrders = 0;
  int totalCustomers = 0;
  int newCustomersToday = 0;

  List<dynamic> recentOrders = [];

  @override
  void initState() {
    super.initState();
    fetchDashboardData();
  }

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  // SAFE NUMBER CONVERSION
  double _toDouble(dynamic value) {
    if (value == null) return 0;
    return double.tryParse(value.toString()) ?? 0;
  }

  int _toInt(dynamic value) {
    if (value == null) return 0;
    return int.tryParse(value.toString()) ?? 0;
  }

  // FETCH DASHBOARD DATA
  Future<void> fetchDashboardData() async {
    if (!mounted) return;

    setState(() {
      _isLoading = true;
      _errorMessage = '';
    });

    try {
      final response = await http
          .get(Uri.parse(apiUrl), headers: {'Accept': 'application/json'})
          .timeout(const Duration(seconds: 15));

      if (response.statusCode != 200) {
        throw Exception('Server error: ${response.statusCode}');
      }

      final body = response.body.trim();

      if (body.isEmpty) {
        throw Exception('Empty response from server');
      }

      dynamic decoded;

      try {
        decoded = jsonDecode(body);
      } catch (_) {
        throw Exception('Invalid API response. Check dashboard_stats.php');
      }

      if (decoded is! Map) {
        throw Exception('Invalid dashboard data format');
      }

      if (decoded['success'] != true) {
        throw Exception(
          decoded['message']?.toString() ?? 'Dashboard loading failed',
        );
      }

      final d = decoded['data'];

      if (d is! Map) {
        throw Exception('Dashboard data not found');
      }

      final ordersData = d['recent_orders'];

      if (!mounted) return;

      setState(() {
        totalRevenue = _toDouble(d['total_revenue']);
        totalOrders = _toInt(d['total_orders']);
        pendingOrders = _toInt(d['pending_orders']);
        totalCustomers = _toInt(d['total_customers']);
        newCustomersToday = _toInt(d['new_customers_today']);

        recentOrders = ordersData is List ? ordersData : [];

        _errorMessage = '';
        _isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        _isLoading = false;
        _errorMessage = e.toString().replaceFirst('Exception: ', '');
      });
    }
  }

  String formatCurrency(double amount) => '₹${amount.toStringAsFixed(2)}';

  Color _getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'delivered':
        return const Color(0xFF4CAF50);
      case 'processing':
      case 'paid':
        return const Color(0xFF2196F3);
      case 'pending':
        return const Color(0xFFFF9800);
      case 'cancelled':
        return const Color(0xFFF44336);
      case 'shipped':
        return const Color(0xFF2196F3);
      default:
        return const Color(0xFF7A8A9A);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bg,
      drawer: _buildDrawer(context),
      body: SafeArea(
        child: RefreshIndicator(
          color: navy,
          onRefresh: fetchDashboardData,
          child: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildAppBar(),
                if (_showSearchBar) _buildSearchBar(),
                const SizedBox(height: 20),

                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Dashboard',
                        style: TextStyle(
                          fontSize: 26,
                          fontWeight: FontWeight.bold,
                          color: navy,
                        ),
                      ),
                      SizedBox(height: 6),
                      Text(
                        "Here's what's happening today.",
                        style: TextStyle(fontSize: 13, color: grey),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 20),
                _buildRevenueCard(),
                const SizedBox(height: 16),

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Row(
                    children: [
                      Expanded(
                        child: _buildStatCard(
                          label: 'ORDERS',
                          value: _isLoading ? '...' : totalOrders.toString(),
                          subtext: _isLoading
                              ? 'Loading...'
                              : '$pendingOrders pending',
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _buildStatCard(
                          label: 'CUSTOMERS',
                          value: _isLoading ? '...' : totalCustomers.toString(),
                          subtext: _isLoading
                              ? 'Loading...'
                              : '$newCustomersToday new today',
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 20),
                _buildSalesTrendCard(),
                const SizedBox(height: 24),

                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Recent Orders',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: navy,
                        ),
                      ),
                      Text(
                        'VIEW ALL',
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                          color: grey,
                          letterSpacing: 0.8,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 12),

                if (_isLoading)
                  const Padding(
                    padding: EdgeInsets.all(20),
                    child: Center(
                      child: CircularProgressIndicator(color: navy),
                    ),
                  )
                else if (_errorMessage.isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Column(
                        children: [
                          const Icon(
                            Icons.error_outline,
                            color: Colors.red,
                            size: 30,
                          ),
                          const SizedBox(height: 8),
                          const Text(
                            'Dashboard data loading failed',
                            style: TextStyle(
                              color: navy,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 5),
                          Text(
                            _errorMessage,
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              color: Colors.red,
                              fontSize: 11,
                            ),
                          ),
                          const SizedBox(height: 10),
                          TextButton(
                            onPressed: fetchDashboardData,
                            child: const Text('Retry'),
                          ),
                        ],
                      ),
                    ),
                  )
                else if (recentOrders.isEmpty)
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                    child: Text(
                      'No recent orders found.',
                      style: TextStyle(color: grey),
                    ),
                  )
                else
                  ...recentOrders.take(5).map((order) {
                    final status = (order['order_status'] ?? 'PENDING')
                        .toString();

                    return Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: _buildOrderItem(
                        imageUrl: (order['product_image'] ?? '').toString(),
                        title: (order['product_title'] ?? 'Product').toString(),
                        orderId: (order['order_number'] ?? '').toString(),
                        price: formatCurrency(_toDouble(order['total'])),
                        status: status.toUpperCase(),
                        statusColor: _getStatusColor(status),
                      ),
                    );
                  }),

                const SizedBox(height: 20),
                _buildProInsightCard(),
                const SizedBox(height: 24),
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: _buildBottomNav(context),
    );
  }

  // DRAWER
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
              color: navy,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    height: 58,
                    width: 58,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: Image.asset(
                        'assets/images/logo.png',
                        fit: BoxFit.contain,
                        errorBuilder: (_, __, ___) =>
                            const Icon(Icons.spa, color: navy, size: 28),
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

            _drawerItem(
              Icons.dashboard,
              'Dashboard',
              true,
              () => Navigator.pop(context),
            ),

            _drawerItem(Icons.inventory_2_outlined, 'Products', false, () {
              Navigator.pop(context);
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const CatalogPage()),
              );
            }),

            _drawerItem(Icons.shopping_bag_outlined, 'Orders', false, () {
              Navigator.pop(context);
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const ManageOrdersPage()),
              );
            }),

            _drawerItem(Icons.people_outline, 'Customers', false, () {
              Navigator.pop(context);
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const ManageCustomerPage()),
              );
            }),

            _drawerItem(Icons.notifications_none, 'Notifications', false, () {
              Navigator.pop(context);
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const NotificationPage()),
              );
            }),

            _drawerItem(Icons.local_offer_outlined, 'Coupons', false, () {
              Navigator.pop(context);
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const MarketingCouponsPage()),
              );
            }),

            _drawerItem(Icons.star_outline_rounded, 'Reviews', false, () {
              Navigator.pop(context);
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const CustomerReviewsPage()),
              );
            }),

            _drawerItem(Icons.person_outline, 'Profile', false, () {
              Navigator.pop(context);
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const ProfilePage()),
              );
            }),

            const Spacer(),
            const Divider(height: 1),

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

  // DRAWER ITEM
  Widget _drawerItem(
    IconData icon,
    String title,
    bool active,
    VoidCallback onTap,
  ) {
    return ListTile(
      onTap: onTap,
      leading: Icon(icon, color: active ? green : grey, size: 22),
      title: Text(
        title,
        style: TextStyle(
          fontSize: 14,
          fontWeight: active ? FontWeight.bold : FontWeight.w500,
          color: active ? green : navy,
        ),
      ),
      trailing: active
          ? Container(
              height: 6,
              width: 6,
              decoration: const BoxDecoration(
                color: green,
                shape: BoxShape.circle,
              ),
            )
          : null,
    );
  }

  // SEARCH BAR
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
          decoration: const InputDecoration(
            hintText: 'Search products, orders, customers...',
            hintStyle: TextStyle(color: Color(0xFF9EADBC), fontSize: 13),
            prefixIcon: Icon(Icons.search, color: grey, size: 20),
            border: InputBorder.none,
            contentPadding: EdgeInsets.symmetric(vertical: 14),
          ),
        ),
      ),
    );
  }

  // APP BAR
  Widget _buildAppBar() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      color: Colors.white,
      child: Row(
        children: [
          Builder(
            builder: (ctx) => GestureDetector(
              onTap: () => Scaffold.of(ctx).openDrawer(),
              child: const Icon(Icons.menu, color: navy, size: 24),
            ),
          ),
          const SizedBox(width: 12),

          SizedBox(
            height: 34,
            width: 34,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(6),
              child: Image.asset(
                'assets/images/logo.png',
                fit: BoxFit.contain,
                errorBuilder: (_, __, ___) => Container(
                  color: navy,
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
              color: navy,
            ),
          ),

          const Spacer(),

          GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const NotificationPage()),
              );
            },
            child: const Icon(Icons.notifications_none, color: navy, size: 24),
          ),

          const SizedBox(width: 14),

          GestureDetector(
            onTap: () {
              setState(() => _showSearchBar = !_showSearchBar);
            },
            child: Icon(
              _showSearchBar ? Icons.close : Icons.search,
              color: navy,
              size: 24,
            ),
          ),
        ],
      ),
    );
  }

  // REVENUE CARD
  Widget _buildRevenueCard() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: navy,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'TOTAL REVENUE',
            style: TextStyle(
              color: Colors.white70,
              fontSize: 11,
              letterSpacing: 1,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            _isLoading ? '...' : formatCurrency(totalRevenue),
            style: const TextStyle(
              color: Colors.white,
              fontSize: 30,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),
          const Row(
            children: [
              Icon(Icons.trending_up, color: Color(0xFF81C784), size: 18),
              SizedBox(width: 6),
              Text(
                'Revenue Overview',
                style: TextStyle(color: Color(0xFF81C784), fontSize: 12),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // STAT CARD
  Widget _buildStatCard({
    required String label,
    required String value,
    required String subtext,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE8ECF0)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(
              color: grey,
              fontSize: 10,
              letterSpacing: 1,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            value,
            style: const TextStyle(
              fontSize: 25,
              fontWeight: FontWeight.bold,
              color: navy,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            subtext,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(color: grey, fontSize: 11),
          ),
        ],
      ),
    );
  }

  // SALES TREND
  Widget _buildSalesTrendCard() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: const Color(0xFFE8ECF0)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Sales Trend',
            style: TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.bold,
              color: navy,
            ),
          ),
          const SizedBox(height: 4),
          const Text(
            'Your sales performance overview',
            style: TextStyle(fontSize: 12, color: grey),
          ),
          const SizedBox(height: 20),
          SizedBox(
            height: 150,
            width: double.infinity,
            child: CustomPaint(painter: _SalesTrendPainter()),
          ),
          const SizedBox(height: 10),
          const Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Mon', style: TextStyle(fontSize: 11, color: grey)),
              Text('Tue', style: TextStyle(fontSize: 11, color: grey)),
              Text('Wed', style: TextStyle(fontSize: 11, color: grey)),
              Text('Thu', style: TextStyle(fontSize: 11, color: grey)),
              Text('Fri', style: TextStyle(fontSize: 11, color: grey)),
              Text('Sat', style: TextStyle(fontSize: 11, color: grey)),
              Text('Sun', style: TextStyle(fontSize: 11, color: grey)),
            ],
          ),
        ],
      ),
    );
  }

  // RECENT ORDER ITEM - IMAGE FIX
  Widget _buildOrderItem({
    required String imageUrl,
    required String title,
    required String orderId,
    required String price,
    required String status,
    required Color statusColor,
  }) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFFE8ECF0)),
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: imageUrl.trim().isNotEmpty
                ? Image.asset(
                    imageUrl.trim(),
                    height: 48,
                    width: 48,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        height: 48,
                        width: 48,
                        color: const Color(0xFFF0F2F5),
                        child: const Icon(
                          Icons.image_not_supported_outlined,
                          color: grey,
                        ),
                      );
                    },
                  )
                : Container(
                    height: 48,
                    width: 48,
                    color: const Color(0xFFF0F2F5),
                    child: const Icon(Icons.shopping_bag_outlined, color: grey),
                  ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: navy,
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  orderId,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(color: grey, fontSize: 11),
                ),
                const SizedBox(height: 6),
                Text(
                  price,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 13,
                    color: navy,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 6),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
            decoration: BoxDecoration(
              color: statusColor.withOpacity(0.12),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              status,
              style: TextStyle(
                color: statusColor,
                fontSize: 9,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // PRO INSIGHT
  Widget _buildProInsightCard() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: const Color(0xFFEAF3ED),
        borderRadius: BorderRadius.circular(16),
      ),
      child: const Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.lightbulb_outline, color: green, size: 24),
          SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Pro Insight',
                  style: TextStyle(
                    color: Color(0xFF315B3C),
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 6),
                Text(
                  'Keep track of your orders and customer activity to grow your CuteKaya store.',
                  style: TextStyle(
                    color: Color(0xFF52735C),
                    fontSize: 12,
                    height: 1.5,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // BOTTOM NAVIGATION
  Widget _buildBottomNav(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(top: BorderSide(color: Color(0xFFE8ECF0))),
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _bottomItem(Icons.dashboard_outlined, 'Home', true, () {}),
              _bottomItem(Icons.inventory_2_outlined, 'Products', false, () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const CatalogPage()),
                );
              }),
              _bottomItem(Icons.shopping_bag_outlined, 'Orders', false, () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const ManageOrdersPage()),
                );
              }),
              _bottomItem(Icons.people_outline, 'Customers', false, () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const ManageCustomerPage()),
                );
              }),
              _bottomItem(Icons.person_outline, 'Profile', false, () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const ProfilePage()),
                );
              }),
            ],
          ),
        ),
      ),
    );
  }

  Widget _bottomItem(
    IconData icon,
    String label,
    bool active,
    VoidCallback onTap,
  ) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 6),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: active ? green : grey, size: 22),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(
                fontSize: 10,
                color: active ? green : grey,
                fontWeight: active ? FontWeight.bold : FontWeight.normal,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// SALES TREND PAINTER
typedef _SalesTrendPainter = _DashboardSalesTrendPainter;

class _DashboardSalesTrendPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    const green = Color(0xFF4A7C59);

    final points = [
      Offset(0, size.height * 0.75),
      Offset(size.width * 0.16, size.height * 0.62),
      Offset(size.width * 0.32, size.height * 0.70),
      Offset(size.width * 0.48, size.height * 0.38),
      Offset(size.width * 0.64, size.height * 0.48),
      Offset(size.width * 0.80, size.height * 0.22),
      Offset(size.width, size.height * 0.30),
    ];

    final linePath = Path()..moveTo(points.first.dx, points.first.dy);

    for (int i = 1; i < points.length; i++) {
      linePath.lineTo(points[i].dx, points[i].dy);
    }

    final fillPath = Path()
      ..moveTo(points.first.dx, size.height)
      ..lineTo(points.first.dx, points.first.dy);

    for (int i = 1; i < points.length; i++) {
      fillPath.lineTo(points[i].dx, points[i].dy);
    }

    fillPath
      ..lineTo(size.width, size.height)
      ..close();

    final fillPaint = Paint()
      ..shader = LinearGradient(
        colors: [green.withOpacity(0.25), green.withOpacity(0.02)],
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
      ).createShader(Rect.fromLTWH(0, 0, size.width, size.height));

    canvas.drawPath(fillPath, fillPaint);

    final linePaint = Paint()
      ..color = green
      ..strokeWidth = 2.5
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    canvas.drawPath(linePath, linePaint);

    final dotPaint = Paint()
      ..color = green
      ..style = PaintingStyle.fill;

    for (final point in points) {
      canvas.drawCircle(point, 3.5, dotPaint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
