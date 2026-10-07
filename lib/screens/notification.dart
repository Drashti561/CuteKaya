import 'package:flutter/material.dart';
import 'dashboard.dart';
import 'catalog.dart';
import 'manage_orders.dart';
import 'manage_customer.dart';
import 'profile.dart';

class NotificationPage extends StatefulWidget {
  const NotificationPage({super.key});

  @override
  State<NotificationPage> createState() => _NotificationPageState();
}

class _NotificationPageState extends State<NotificationPage> {
  String _selectedAudience = 'All Users';
  String _selectedDelivery = 'Send Now';

  // ✅ Search bar toggle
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
      backgroundColor: Colors.white,
      drawer: _buildDrawer(context),
      body: SafeArea(
        child: Column(
          children: [
            _buildAppBar(context),
            if (_showSearchBar) _buildSearchBar(),
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 20),

                    // 🔹 HEADING
                    const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Notification',
                            style: TextStyle(
                              fontSize: 26,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF0A1F33),
                            ),
                          ),
                          SizedBox(height: 6),
                          Text(
                            'Send a push notification to your customers.',
                            style: TextStyle(
                              fontSize: 13,
                              color: Color(0xFF7A8A9A),
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 24),

                    _buildLabel('NOTIFICATION TITLE'),
                    const SizedBox(height: 8),
                    _buildTextField(hint: 'e.g. New Seasonal Collection!'),

                    const SizedBox(height: 20),

                    _buildLabel('MESSAGE BODY'),
                    const SizedBox(height: 8),
                    _buildTextField(
                      hint: 'Craft a compelling message for your audience...',
                      maxLines: 5,
                    ),

                    const SizedBox(height: 20),

                    _buildLabel('NOTIFICATION IMAGE (OPTIONAL)'),
                    const SizedBox(height: 8),
                    _buildUploadBox(),

                    const SizedBox(height: 20),

                    _buildLabel('TARGET AUDIENCE'),
                    const SizedBox(height: 10),
                    _buildAudienceChips(),

                    const SizedBox(height: 20),

                    _buildLabel('DELIVERY SCHEDULE'),
                    const SizedBox(height: 10),
                    _buildDeliveryChips(),

                    const SizedBox(height: 28),

                    _buildSendButton(),

                    const SizedBox(height: 30),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: _buildBottomNav(context),
    );
  }

  // ═════════════════════════════════════════════
  // ✅ DRAWER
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
            _drawerItem(Icons.notifications_none, 'Notifications', true, () {
              Navigator.pop(context);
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
      title: Text(title,
          style: TextStyle(
              fontSize: 14,
              fontWeight: active ? FontWeight.bold : FontWeight.w500,
              color: active
                  ? const Color(0xFF4A7C59)
                  : const Color(0xFF0A1F33))),
      trailing: active
          ? Container(
              height: 6,
              width: 6,
              decoration: const BoxDecoration(
                  color: Color(0xFF4A7C59), shape: BoxShape.circle),
            )
          : null,
    );
  }

  // ✅ SEARCH BAR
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
            hintText: 'Search...',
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

          // ✅ NOTIFICATION (self)
          GestureDetector(
            onTap: () {},
            child: const Icon(Icons.notifications_none,
                color: Color(0xFF0A1F33), size: 24),
          ),
          const SizedBox(width: 14),

          // ✅ SEARCH toggle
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

  Widget _buildLabel(String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w600,
          color: Color(0xFF7A8A9A),
          letterSpacing: 1.0,
        ),
      ),
    );
  }

  Widget _buildTextField({
    required String hint,
    int maxLines = 1,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: TextField(
        maxLines: maxLines,
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: const TextStyle(
            color: Color(0xFF9EADBC),
            fontSize: 13,
          ),
          contentPadding: const EdgeInsets.symmetric(
            vertical: 16,
            horizontal: 14,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: const BorderSide(color: Color(0xFFE0E4E8)),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: const BorderSide(color: Color(0xFF0A1F33)),
          ),
        ),
      ),
    );
  }

  Widget _buildUploadBox() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 34),
        decoration: BoxDecoration(
          color: const Color(0xFFFAFBFC),
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: const Color(0xFFD8DEE5),
            width: 1.2,
            style: BorderStyle.solid,
          ),
        ),
        child: Column(
          children: [
            Container(
              height: 40,
              width: 40,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: const Color(0xFFE0E4E8)),
              ),
              child: const Icon(
                Icons.image_outlined,
                color: Color(0xFF0A1F33),
                size: 22,
              ),
            ),
            const SizedBox(height: 12),
            const Text(
              'Tap to upload asset',
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w500,
                color: Color(0xFF0A1F33),
              ),
            ),
            const SizedBox(height: 4),
            const Text(
              'JPG, PNG, WEBP • Max 2MB',
              style: TextStyle(
                fontSize: 10,
                color: Color(0xFF9EADBC),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAudienceChips() {
    final audiences = [
      'All Users',
      'New Users',
      'Premium Members',
      'Inactive (30d+)',
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Wrap(
        spacing: 10,
        runSpacing: 10,
        children: audiences.map((a) {
          final isActive = _selectedAudience == a;
          return GestureDetector(
            onTap: () => setState(() => _selectedAudience = a),
            child: Container(
              padding: const EdgeInsets.symmetric(
                  horizontal: 16, vertical: 10),
              decoration: BoxDecoration(
                color: isActive
                    ? const Color(0xFFEAF3EC)
                    : Colors.white,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: isActive
                      ? const Color(0xFF4CAF50).withOpacity(0.4)
                      : const Color(0xFFD8DEE5),
                ),
              ),
              child: Text(
                a,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  color: isActive
                      ? const Color(0xFF0A1F33)
                      : const Color(0xFF4A5A6A),
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildDeliveryChips() {
    final deliveries = ['Send Now', 'Schedule Date'];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        children: deliveries.map((d) {
          final isActive = _selectedDelivery == d;
          return Expanded(
            child: Padding(
              padding: EdgeInsets.only(
                right: d == 'Send Now' ? 10 : 0,
              ),
              child: GestureDetector(
                onTap: () => setState(() => _selectedDelivery = d),
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  decoration: BoxDecoration(
                    color: isActive
                        ? const Color(0xFFEAF3EC)
                        : Colors.white,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                      color: isActive
                          ? const Color(0xFF4CAF50).withOpacity(0.4)
                          : const Color(0xFFD8DEE5),
                    ),
                  ),
                  child: Center(
                    child: Text(
                      d,
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                        color: isActive
                            ? const Color(0xFF0A1F33)
                            : const Color(0xFF4A5A6A),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildSendButton() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: SizedBox(
        width: double.infinity,
        height: 52,
        child: ElevatedButton.icon(
          onPressed: () {},
          icon: const Icon(Icons.send, color: Colors.white, size: 18),
          label: const Text(
            'SEND NOTIFICATION',
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.bold,
              letterSpacing: 1.2,
              color: Colors.white,
            ),
          ),
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF0A1F33),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
            elevation: 0,
          ),
        ),
      ),
    );
  }

  // ═════════════════════════════════════════════
  // ✅ BOTTOM NAV (Dashboard jemvu)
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
            active: false,
            onTap: () {
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(
                    builder: (context) => const DashboardPage()),
                (route) => false,
              );
            },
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