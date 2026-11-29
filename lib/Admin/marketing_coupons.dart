import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import 'dashboard.dart';
import 'catalog.dart';
import 'manage_orders.dart';
import 'manage_customer.dart';
import 'notification.dart';
import 'profile.dart';
import 'customer_reviews.dart';

class MarketingCouponsPage extends StatefulWidget {
  const MarketingCouponsPage({super.key});

  @override
  State<MarketingCouponsPage> createState() => _MarketingCouponsPageState();
}

class _MarketingCouponsPageState extends State<MarketingCouponsPage> {
  static const String apiUrl = 'http://10.223.145.201/cashfree_api/rewards.php';

  static const Color navy = Color(0xFF0A1F33);
  static const Color green = Color(0xFF4A7C59);
  static const Color background = Color(0xFFF7F8FA);

  bool _isLoading = true;

  List<Map<String, dynamic>> _coupons = [];

  double _totalDiscountValue = 0;

  @override
  void initState() {
    super.initState();
    _loadCoupons();
  }

  // ================= LOAD COUPONS =================

  Future<void> _loadCoupons() async {
    if (!mounted) return;

    setState(() => _isLoading = true);

    try {
      final response = await http.get(Uri.parse(apiUrl));

      final data = jsonDecode(response.body);

      if (response.statusCode == 200 && data['success'] == true) {
        final List<dynamic> couponData = data['rewards'] ?? [];

        final coupons = couponData
            .map((e) => Map<String, dynamic>.from(e))
            .toList();

        double totalDiscount = 0;

        for (final coupon in coupons) {
          totalDiscount +=
              double.tryParse(coupon['discount_value']?.toString() ?? '0') ?? 0;
        }

        if (!mounted) return;

        setState(() {
          _coupons = coupons;
          _totalDiscountValue = totalDiscount;
          _isLoading = false;
        });
      } else {
        if (!mounted) return;
        setState(() => _isLoading = false);
        _showMessage(data['message'] ?? 'Failed to load coupons');
      }
    } catch (e) {
      if (!mounted) return;
      setState(() => _isLoading = false);
      _showMessage('Unable to connect to server');
    }
  }

  // ================= MESSAGE =================

  void _showMessage(String message) {
    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: navy,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  // ================= NAVIGATION =================

  void _openPage(Widget page) {
    Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => page));
  }

  void _openNotifications() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const NotificationPage()),
    );
  }

  // ================= ADD COUPON =================

  void _showAddCouponDialog() {
    final codeController = TextEditingController();
    final valueController = TextEditingController();

    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
          title: const Text(
            'Add Coupon',
            style: TextStyle(color: navy, fontWeight: FontWeight.bold),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: codeController,
                textCapitalization: TextCapitalization.characters,
                decoration: const InputDecoration(
                  labelText: 'Coupon Code',
                  prefixIcon: Icon(Icons.local_offer_outlined, color: green),
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 14),
              TextField(
                controller: valueController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Discount Value',
                  prefixIcon: Icon(Icons.discount_outlined, color: green),
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
              const Text(
                'Coupon creation API is not connected yet.',
                style: TextStyle(fontSize: 12, color: Colors.grey),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                if (codeController.text.trim().isEmpty ||
                    valueController.text.trim().isEmpty) {
                  _showMessage('Please fill all fields');
                  return;
                }

                _showMessage('Coupon API is not connected yet');
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: green,
                foregroundColor: Colors.white,
              ),
              child: const Text('Save'),
            ),
          ],
        );
      },
    ).then((_) {
      codeController.dispose();
      valueController.dispose();
    });
  }

  // ================= HEADER =================

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      backgroundColor: Colors.white,
      foregroundColor: navy,
      elevation: 0.5,
      titleSpacing: 0,
      iconTheme: const IconThemeData(color: navy),
      title: Row(
        children: [
          Image.asset(
            'assets/images/logo.png',
            height: 32,
            width: 32,
            fit: BoxFit.contain,
            errorBuilder: (_, __, ___) => const Icon(Icons.spa, color: green),
          ),
          const SizedBox(width: 8),
          const Text(
            'CuteKaya',
            style: TextStyle(
              color: navy,
              fontSize: 17,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
      actions: [
        IconButton(
          icon: const Icon(Icons.notifications_none, color: navy),
          onPressed: _openNotifications,
        ),
        IconButton(
          icon: const Icon(Icons.refresh, color: navy),
          onPressed: _loadCoupons,
        ),
      ],
    );
  }

  // ================= DRAWER =================

  Widget _buildDrawer() {
    return Drawer(
      backgroundColor: Colors.white,
      child: SafeArea(
        child: Column(
          children: [
            Container(
              width: double.infinity,
              color: navy,
              padding: const EdgeInsets.symmetric(vertical: 25),
              child: Column(
                children: [
                  Image.asset(
                    'assets/images/logo.png',
                    height: 65,
                    width: 65,
                    errorBuilder: (_, __, ___) =>
                        const Icon(Icons.spa, size: 50, color: Colors.white),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    'CuteKaya Admin',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 19,
                    ),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    'Management Panel',
                    style: TextStyle(color: Colors.white70, fontSize: 12),
                  ),
                ],
              ),
            ),
            const Divider(height: 1),
            Expanded(
              child: ListView(
                padding: EdgeInsets.zero,
                children: [
                  _drawerItem(
                    Icons.dashboard_outlined,
                    'Dashboard',
                    const DashboardPage(),
                  ),
                  _drawerItem(
                    Icons.inventory_2_outlined,
                    'Products',
                    const CatalogPage(),
                  ),
                  _drawerItem(
                    Icons.shopping_bag_outlined,
                    'Orders',
                    const ManageOrdersPage(),
                  ),
                  _drawerItem(
                    Icons.people_outline,
                    'Customers',
                    const ManageCustomerPage(),
                  ),
                  _drawerItem(
                    Icons.notifications_outlined,
                    'Notifications',
                    const NotificationPage(),
                  ),
                  _drawerItem(
                    Icons.local_offer_outlined,
                    'Coupons',
                    const MarketingCouponsPage(),
                    selected: true,
                  ),
                  _drawerItem(
                    Icons.reviews_outlined,
                    'Reviews',
                    const CustomerReviewsPage(),
                  ),
                  _drawerItem(
                    Icons.person_outline,
                    'Profile',
                    const ProfilePage(),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _drawerItem(
    IconData icon,
    String title,
    Widget page, {
    bool selected = false,
  }) {
    return ListTile(
      leading: Icon(icon, color: selected ? green : navy),
      title: Text(
        title,
        style: TextStyle(
          color: selected ? green : navy,
          fontWeight: selected ? FontWeight.w600 : FontWeight.normal,
        ),
      ),
      selected: selected,
      selectedTileColor: green.withOpacity(0.08),
      onTap: () {
        Navigator.pop(context);
        if (!selected) _openPage(page);
      },
    );
  }

  // ================= MAIN SCREEN =================

  @override
  Widget build(BuildContext context) {
    final activeCoupons = _coupons.where((coupon) {
      return coupon['is_active'].toString() == '1';
    }).length;

    return Scaffold(
      backgroundColor: background,
      drawer: _buildDrawer(),
      appBar: _buildAppBar(),

      body: SafeArea(
        top: false,
        child: RefreshIndicator(
          onRefresh: _loadCoupons,
          color: green,
          child: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.fromLTRB(16, 14, 16, 100),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // TITLE
                const Text(
                  'Marketing & Coupons',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: navy,
                  ),
                ),
                const SizedBox(height: 4),
                const Text(
                  'Manage rewards and campaign performance.',
                  style: TextStyle(fontSize: 12, color: Color(0xFF7A8A9A)),
                ),

                const SizedBox(height: 18),

                // STATS
                Row(
                  children: [
                    Expanded(
                      child: _buildStatCard(
                        badgeText: 'Active',
                        badgeColor: green,
                        label: 'TOTAL COUPONS',
                        value: _coupons.length.toString(),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: _buildStatCard(
                        badgeText: 'Total',
                        badgeColor: navy,
                        label: 'ACTIVE COUPONS',
                        value: activeCoupons.toString(),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 14),

                // DISCOUNT OVERVIEW
                _buildVelocityChart(),

                const SizedBox(height: 20),

                // COUPON TITLE
                Row(
                  children: [
                    const Expanded(
                      child: Text(
                        'Active Coupons',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: navy,
                        ),
                      ),
                    ),
                    TextButton(
                      onPressed: _loadCoupons,
                      child: const Text(
                        'View History',
                        style: TextStyle(
                          fontSize: 11,
                          color: green,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 8),

                // COUPONS
                if (_isLoading)
                  const Center(
                    child: Padding(
                      padding: EdgeInsets.all(28),
                      child: CircularProgressIndicator(color: green),
                    ),
                  )
                else if (_coupons.isEmpty)
                  _buildEmptyState()
                else
                  ..._coupons.map((coupon) {
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: _buildCouponCard(coupon),
                    );
                  }),

                const SizedBox(height: 8),

                // DISCOUNT TOTAL
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.grey.shade200),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.discount_outlined, color: green),
                      const SizedBox(width: 10),
                      const Expanded(
                        child: Text(
                          'Total Discount Value',
                          style: TextStyle(
                            color: navy,
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      Text(
                        _totalDiscountValue.toStringAsFixed(0),
                        style: const TextStyle(
                          color: navy,
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),

      // ADD COUPON
      floatingActionButton: FloatingActionButton(
        onPressed: _showAddCouponDialog,
        backgroundColor: navy,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        child: const Icon(Icons.add, color: Colors.white),
      ),

      // BOTTOM NAV
      bottomNavigationBar: _buildBottomNav(),
    );
  }

  // ================= STAT CARD =================

  Widget _buildStatCard({
    required String badgeText,
    required Color badgeColor,
    required String label,
    required String value,
  }) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFEEEEEE)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                height: 28,
                width: 28,
                decoration: BoxDecoration(
                  color: green.withOpacity(0.10),
                  borderRadius: BorderRadius.circular(7),
                ),
                child: const Icon(
                  Icons.local_offer_outlined,
                  size: 16,
                  color: green,
                ),
              ),
              const Spacer(),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
                decoration: BoxDecoration(
                  color: badgeColor.withOpacity(0.12),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  badgeText,
                  style: TextStyle(
                    fontSize: 9,
                    fontWeight: FontWeight.bold,
                    color: badgeColor,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            label,
            style: const TextStyle(
              fontSize: 9,
              fontWeight: FontWeight.w600,
              color: Color(0xFF9EADBC),
              letterSpacing: 0.6,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: const TextStyle(
              fontSize: 21,
              fontWeight: FontWeight.bold,
              color: navy,
            ),
          ),
        ],
      ),
    );
  }

  // ================= CHART =================

  Widget _buildVelocityChart() {
    final bars = _coupons
        .map((coupon) {
          return double.tryParse(coupon['discount_value'].toString()) ?? 0;
        })
        .take(11)
        .toList();

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFEEEEEE)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'COUPON ACTIVITY',
            style: TextStyle(
              fontSize: 9.5,
              fontWeight: FontWeight.w600,
              color: Color(0xFF7A8A9A),
              letterSpacing: 0.8,
            ),
          ),
          const SizedBox(height: 16),
          SizedBox(
            height: 65,
            child: bars.isEmpty
                ? const Center(
                    child: Text(
                      'No coupon activity available',
                      style: TextStyle(fontSize: 11, color: Colors.grey),
                    ),
                  )
                : Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: List.generate(11, (index) {
                      final value = index < bars.length ? bars[index] : 0.0;
                      final maxValue = bars.isEmpty
                          ? 1.0
                          : bars.reduce((a, b) => a > b ? a : b);

                      final height = maxValue == 0
                          ? 5.0
                          : (value / maxValue) * 65;

                      return Expanded(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 2.5),
                          child: Container(
                            height: height < 5 ? 5 : height,
                            decoration: BoxDecoration(
                              color: index == 4
                                  ? green
                                  : const Color(0xFFC8D6C4),
                              borderRadius: BorderRadius.circular(3),
                            ),
                          ),
                        ),
                      );
                    }),
                  ),
          ),
        ],
      ),
    );
  }

  // ================= COUPON CARD =================

  Widget _buildCouponCard(Map<String, dynamic> coupon) {
    final code = coupon['coupon_code']?.toString() ?? '';
    final type = coupon['discount_type']?.toString() ?? '';

    final value =
        double.tryParse(coupon['discount_value']?.toString() ?? '0') ?? 0;

    final minOrder =
        double.tryParse(coupon['min_order_amount']?.toString() ?? '0') ?? 0;

    final maxDiscount = coupon['max_discount'] == null
        ? null
        : double.tryParse(coupon['max_discount'].toString());

    final expiry = coupon['expiry_date']?.toString() ?? 'No expiry';
    final startDate = coupon['start_date']?.toString() ?? '';

    final isActive = coupon['is_active'].toString() == '1';

    final discountText = type.toLowerCase().contains('percent')
        ? '${value.toStringAsFixed(0)}% OFF'
        : '₹${value.toStringAsFixed(0)} OFF';

    return Container(
      padding: const EdgeInsets.all(13),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFEEEEEE)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  code,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: navy,
                    letterSpacing: 0.4,
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
                decoration: BoxDecoration(
                  color: isActive
                      ? green.withOpacity(0.12)
                      : Colors.orange.withOpacity(0.12),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  isActive ? 'Active' : 'Scheduled',
                  style: TextStyle(
                    fontSize: 9,
                    fontWeight: FontWeight.bold,
                    color: isActive ? green : Colors.orange.shade800,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            type,
            style: const TextStyle(fontSize: 11, color: Color(0xFF7A8A9A)),
          ),
          const SizedBox(height: 12),
          Container(height: 1, color: const Color(0xFFEEEEEE)),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(child: _couponInfo('VALUE', discountText)),
              Expanded(child: _couponInfo('EXPIRES', expiry)),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: _couponInfo(
                  'MIN ORDER',
                  '₹${minOrder.toStringAsFixed(0)}',
                ),
              ),
              Expanded(
                child: _couponInfo(
                  'MAX DISCOUNT',
                  maxDiscount == null
                      ? 'No limit'
                      : '₹${maxDiscount.toStringAsFixed(0)}',
                ),
              ),
            ],
          ),
          if (startDate.isNotEmpty) ...[
            const SizedBox(height: 10),
            _couponInfo('START DATE', startDate),
          ],
        ],
      ),
    );
  }

  // ================= COUPON INFO =================

  Widget _couponInfo(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 9,
            fontWeight: FontWeight.w600,
            color: Color(0xFF9EADBC),
            letterSpacing: 0.7,
          ),
        ),
        const SizedBox(height: 3),
        Text(
          value,
          style: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: Color(0xFF4A5A6A),
          ),
        ),
      ],
    );
  }

  // ================= EMPTY STATE =================

  Widget _buildEmptyState() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFEEEEEE)),
      ),
      child: const Column(
        children: [
          Icon(Icons.local_offer_outlined, size: 40, color: Color(0xFFB0BEC5)),
          SizedBox(height: 10),
          Text(
            'No coupons found',
            style: TextStyle(fontWeight: FontWeight.w600, color: navy),
          ),
          SizedBox(height: 5),
          Text(
            'Coupons will appear here when available.',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 11, color: Color(0xFF7A8A9A)),
          ),
        ],
      ),
    );
  }

  // ================= BOTTOM NAVIGATION =================

  Widget _buildBottomNav() {
    return BottomNavigationBar(
      currentIndex: 0,
      type: BottomNavigationBarType.fixed,
      selectedItemColor: navy,
      unselectedItemColor: const Color(0xFFB0BEC5),
      backgroundColor: Colors.white,
      selectedFontSize: 10,
      unselectedFontSize: 9,
      onTap: (index) {
        switch (index) {
          case 0:
            _openPage(const DashboardPage());
            break;
          case 1:
            _openPage(const CatalogPage());
            break;
          case 2:
            _openPage(const ManageOrdersPage());
            break;
          case 3:
            _openPage(const ManageCustomerPage());
            break;
          case 4:
            _openPage(const ProfilePage());
            break;
        }
      },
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
    );
  }
}
