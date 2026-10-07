import 'package:flutter/material.dart';
import 'catalog.dart';
import 'notification.dart';
import 'manage_orders.dart';
import 'manage_customer.dart';
import 'profile.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  // ✅ Search bar visibility
  bool _showSearchBar = false;
  final TextEditingController _searchCtrl = TextEditingController();

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F8FA),
      // ✅ Drawer menu (left side)
      drawer: _buildDrawer(context),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildAppBar(),
              // ✅ Search bar (jyare visible hoy)
              if (_showSearchBar) _buildSearchBar(),
              const SizedBox(height: 20),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Dashboard',
                        style: TextStyle(
                            fontSize: 26,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF0A1F33))),
                    SizedBox(height: 6),
                    Text("Here's what's happening today.",
                        style: TextStyle(
                            fontSize: 13, color: Color(0xFF7A8A9A))),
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
                            value: '1,204',
                            subtext: '32 pending')),
                    const SizedBox(width: 12),
                    Expanded(
                        child: _buildStatCard(
                            label: 'CUSTOMERS',
                            value: '892',
                            subtext: '14 new today')),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              _buildSalesTrendCard(),
              const SizedBox(height: 24),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: const [
                    Text('Recent Orders',
                        style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF0A1F33))),
                    Text('VIEW ALL',
                        style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                            color: Color(0xFF7A8A9A),
                            letterSpacing: 0.8)),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              _buildOrderItem(
                imagePath: 'assets/aloe_vera_cream.jpeg',
                title: 'Aloe Vera Cream',
                orderId: 'ORDER #1021',
                price: '₹145.00',
                status: 'DELIVERED',
                statusColor: const Color(0xFF4CAF50),
              ),
              const SizedBox(height: 10),
              _buildOrderItem(
                imagePath: 'assets/face_wash.jpeg',
                title: 'Face Wash',
                orderId: 'ORDER #1020',
                price: '₹108.20',
                status: 'PROCESSING',
                statusColor: const Color(0xFF2196F3),
              ),
              const SizedBox(height: 20),
              _buildProInsightCard(),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
      bottomNavigationBar: _buildBottomNav(context),
    );
  }

  // ═════════════════════════════════════════════
  // ✅ DRAWER (MENU) — 3 line click → aa khule
  // ═════════════════════════════════════════════
  Widget _buildDrawer(BuildContext context) {
    return Drawer(
      backgroundColor: Colors.white,
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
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
            _drawerItem(Icons.dashboard, 'Dashboard', true, () {
              Navigator.pop(context);
            }),
            _drawerItem(Icons.inventory_2_outlined, 'Products', false, () {
              Navigator.pop(context);
              Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (context) => const CatalogPage()),
              );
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
            const Spacer(),
            const Divider(height: 1),
            _drawerItem(Icons.logout, 'Logout', false, () {
              Navigator.pop(context);
            }),
            const SizedBox(height: 10),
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

  // ═════════════════════════════════════════════
  // ✅ SEARCH BAR (toggle)
  // ═════════════════════════════════════════════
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

  // ═════════════════════════════════════════════
  // ✅ APP BAR
  // ═════════════════════════════════════════════
  Widget _buildAppBar() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      color: Colors.white,
      child: Row(
        children: [
          // ✅ MENU ICON → Drawer khule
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
              child: Image.asset('assets/CuteKaya_Logo.jpeg',
                  fit: BoxFit.cover,
                  errorBuilder: (c, e, s) => Container(
                        color: const Color(0xFF0A1F33),
                        child: const Icon(Icons.spa,
                            color: Colors.white, size: 16),
                      )),
            ),
          ),
          const SizedBox(width: 10),
          const Text('CuteKaya',
              style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF0A1F33))),
          const Spacer(),

          // ✅ NOTIFICATION ICON → Notification page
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

          // ✅ SEARCH ICON → Search bar toggle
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

  // ─────────────────────────────────────────
  // 🔹 REVENUE CARD
  // ─────────────────────────────────────────
  Widget _buildRevenueCard() => Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
              color: const Color(0xFF0A1F33),
              borderRadius: BorderRadius.circular(14)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('TOTAL REVENUE',
                  style: TextStyle(
                      fontSize: 11,
                      color: Color(0xFFB0BEC5),
                      letterSpacing: 1.2,
                      fontWeight: FontWeight.w600)),
              const SizedBox(height: 10),
              const Text('₹42,920.00',
                  style: TextStyle(
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                      color: Colors.white)),
              const SizedBox(height: 10),
              Row(children: [
                const Icon(Icons.trending_up,
                    color: Color(0xFF4CAF50), size: 16),
                const SizedBox(width: 6),
                RichText(
                  text: const TextSpan(
                    style: TextStyle(fontSize: 12),
                    children: [
                      TextSpan(
                          text: '+12.4% ',
                          style: TextStyle(
                              color: Color(0xFF4CAF50),
                              fontWeight: FontWeight.bold)),
                      TextSpan(
                          text: 'this week',
                          style: TextStyle(color: Color(0xFFB0BEC5))),
                    ],
                  ),
                ),
              ]),
            ],
          ),
        ),
      );

  // ─────────────────────────────────────────
  // 🔹 STAT CARD
  // ─────────────────────────────────────────
  Widget _buildStatCard(
          {required String label,
          required String value,
          required String subtext}) =>
      Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: const Color(0xFFEEEEEE))),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label,
                style: const TextStyle(
                    fontSize: 10,
                    color: Color(0xFF7A8A9A),
                    letterSpacing: 1.0,
                    fontWeight: FontWeight.w600)),
            const SizedBox(height: 10),
            Text(value,
                style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF0A1F33))),
            const SizedBox(height: 4),
            Text(subtext,
                style: const TextStyle(
                    fontSize: 11, color: Color(0xFF7A8A9A))),
          ],
        ),
      );

  // ─────────────────────────────────────────
  // 🔹 SALES TREND
  // ─────────────────────────────────────────
  Widget _buildSalesTrendCard() => Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: const Color(0xFFEEEEEE))),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(children: [
                const Text('SALES TREND',
                    style: TextStyle(
                        fontSize: 11,
                        color: Color(0xFF7A8A9A),
                        letterSpacing: 1.0,
                        fontWeight: FontWeight.w600)),
                const Spacer(),
                _chartToggle('7D', true),
                const SizedBox(width: 6),
                _chartToggle('30D', false),
              ]),
              const SizedBox(height: 20),
              SizedBox(
                  height: 90,
                  width: double.infinity,
                  child: CustomPaint(painter: _WavePainter())),
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: const [
                  Text('MON',
                      style: TextStyle(
                          fontSize: 10, color: Color(0xFF7A8A9A))),
                  Text('WED',
                      style: TextStyle(
                          fontSize: 10, color: Color(0xFF7A8A9A))),
                  Text('FRI',
                      style: TextStyle(
                          fontSize: 10, color: Color(0xFF7A8A9A))),
                  Text('SUN',
                      style: TextStyle(
                          fontSize: 10, color: Color(0xFF7A8A9A))),
                ],
              ),
            ],
          ),
        ),
      );

  Widget _chartToggle(String text, bool active) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
        decoration: BoxDecoration(
          color: active ? const Color(0xFF0A1F33) : Colors.transparent,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
              color: active
                  ? const Color(0xFF0A1F33)
                  : const Color(0xFFE0E0E0)),
        ),
        child: Text(text,
            style: TextStyle(
                fontSize: 10,
                color: active ? Colors.white : const Color(0xFF7A8A9A),
                fontWeight: FontWeight.w600)),
      );

  // ─────────────────────────────────────────
  // 🔹 ORDER ITEM
  // ─────────────────────────────────────────
  Widget _buildOrderItem({
    required String imagePath,
    required String title,
    required String orderId,
    required String price,
    required String status,
    required Color statusColor,
  }) =>
      Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: const Color(0xFFEEEEEE))),
          child: Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.asset(
                  imagePath,
                  height: 50,
                  width: 50,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => Container(
                    height: 50,
                    width: 50,
                    decoration: BoxDecoration(
                        color: const Color(0xFFF1E4D6),
                        borderRadius: BorderRadius.circular(8)),
                    child: const Icon(Icons.spa,
                        color: Colors.white, size: 24),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title,
                        style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF0A1F33))),
                    const SizedBox(height: 4),
                    Text(orderId,
                        style: const TextStyle(
                            fontSize: 10,
                            color: Color(0xFF7A8A9A),
                            letterSpacing: 0.5)),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(price,
                      style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF0A1F33))),
                  const SizedBox(height: 6),
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 8, vertical: 3),
                    decoration: BoxDecoration(
                        color: statusColor.withOpacity(0.12),
                        borderRadius: BorderRadius.circular(20)),
                    child: Text(status,
                        style: TextStyle(
                            fontSize: 9,
                            fontWeight: FontWeight.bold,
                            color: statusColor,
                            letterSpacing: 0.5)),
                  ),
                ],
              ),
            ],
          ),
        ),
      );

  // ─────────────────────────────────────────
  // 🔹 PRO INSIGHT CARD
  // ─────────────────────────────────────────
  Widget _buildProInsightCard() => Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
              color: const Color(0xFFEAF3EC),
              borderRadius: BorderRadius.circular(12)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    height: 32,
                    width: 32,
                    decoration: BoxDecoration(
                        color: const Color(0xFF0A1F33),
                        borderRadius: BorderRadius.circular(8)),
                    child: const Icon(Icons.insights,
                        color: Colors.white, size: 18),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Text('Pro Insight',
                            style: TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF0A1F33))),
                        SizedBox(height: 6),
                        Text(
                            'Inventory for "Desert Rose" is reaching critical levels. Consider placing an order with suppliers soon.',
                            style: TextStyle(
                                fontSize: 12,
                                color: Color(0xFF4A5A6A),
                                height: 1.4)),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              const Text('MANAGE INVENTORY →',
                  style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF0A1F33),
                      letterSpacing: 0.8)),
            ],
          ),
        ),
      );

  // ═════════════════════════════════════════════
  // ✅ BOTTOM NAV
  // ═════════════════════════════════════════════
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
            active: true,
            onTap: () {},
          ),
          _navItem(
            icon: Icons.layers_outlined,
            label: 'Products',
            active: false,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (context) => const CatalogPage()),
              );
            },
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

// ─────────────────────────────────────────
// 🔹 WAVE PAINTER
// ─────────────────────────────────────────
class _WavePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFF0A1F33)
      ..strokeWidth = 1.5
      ..style = PaintingStyle.stroke;
    final fillPaint = Paint()
      ..shader = const LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [Color(0x330A1F33), Color(0x000A1F33)],
      ).createShader(Rect.fromLTWH(0, 0, size.width, size.height))
      ..style = PaintingStyle.fill;
    final path = Path();
    path.moveTo(0, size.height * 0.7);
    path.cubicTo(size.width * 0.15, size.height * 0.9,
        size.width * 0.25, size.height * 0.3,
        size.width * 0.4, size.height * 0.5);
    path.cubicTo(size.width * 0.55, size.height * 0.7,
        size.width * 0.65, size.height * 0.2,
        size.width * 0.8, size.height * 0.4);
    path.cubicTo(size.width * 0.9, size.height * 0.55,
        size.width * 0.95, size.height * 0.35,
        size.width, size.height * 0.5);
    final fillPath = Path.from(path)
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();
    canvas.drawPath(fillPath, fillPaint);
    canvas.drawPath(path, paint);
    final dotPaint = Paint()..color = const Color(0xFF0A1F33);
    canvas.drawCircle(
        Offset(size.width * 0.75, size.height * 0.35), 4, dotPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}