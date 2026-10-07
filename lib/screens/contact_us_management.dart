import 'package:flutter/material.dart';
import 'dashboard.dart';
import 'catalog.dart';
import 'notification.dart';
import 'manage_orders.dart';
import 'manage_customer.dart';
import 'profile.dart';

class ContactUsManagementPage extends StatefulWidget {
  const ContactUsManagementPage({super.key});

  @override
  State<ContactUsManagementPage> createState() =>
      _ContactUsManagementPageState();
}

class _ContactUsManagementPageState extends State<ContactUsManagementPage> {
  // 🔹 Controllers
  final TextEditingController _emailCtrl = TextEditingController(
    text: 'supportcutekaya@gmail.com',
  );
  final TextEditingController _phoneCtrl = TextEditingController(
    text: '+91 123456789',
  );
  final TextEditingController _streetCtrl = TextEditingController(
    text: 'Ahmedabad',
  );
  final TextEditingController _cityCtrl = TextEditingController(
    text: 'San Francisco, CA 94107',
  );

  // ✅ Search bar toggle
  bool _showSearchBar = false;
  final TextEditingController _searchCtrl = TextEditingController();

  // 🔹 Toggle state
  bool _liveChatEnabled = true;

  @override
  void dispose() {
    _emailCtrl.dispose();
    _phoneCtrl.dispose();
    _streetCtrl.dispose();
    _cityCtrl.dispose();
    _searchCtrl.dispose();
    super.dispose();
  }

  void _onSave() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('✅ Changes saved successfully!'),
        backgroundColor: Color(0xFF4CAF50),
        duration: Duration(seconds: 2),
      ),
    );
  }

  void _onViewMap() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('🗺️ Opening map...'),
        backgroundColor: Color(0xFF0A1F33),
        duration: Duration(seconds: 2),
      ),
    );
  }

  void _onAddSocial() {
    final platformCtrl = TextEditingController();
    final linkCtrl = TextEditingController();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
        ),
        title: const Text(
          'Add Social Media',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Color(0xFF0A1F33),
          ),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: platformCtrl,
              decoration: const InputDecoration(
                labelText: 'Platform',
                hintText: 'e.g. Instagram',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: linkCtrl,
              decoration: const InputDecoration(
                labelText: 'Link',
                hintText: 'https://...',
                border: OutlineInputBorder(),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text(
              'CANCEL',
              style: TextStyle(color: Color(0xFF7A8A9A)),
            ),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('✅ ${platformCtrl.text} added!'),
                  backgroundColor: const Color(0xFF4CAF50),
                  duration: const Duration(seconds: 2),
                ),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF0A1F33),
            ),
            child: const Text(
              'ADD',
              style: TextStyle(color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F8FA),
      drawer: _buildDrawer(context),
      body: SafeArea(
        child: Column(
          children: [
            _buildAppBar(context),
            if (_showSearchBar) _buildSearchBar(),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 40),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'CONFIGURATION',
                      style: TextStyle(
                        fontSize: 10.5,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF9EADBC),
                        letterSpacing: 1.2,
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Contact Us Management',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF0A1F33),
                      ),
                    ),
                    const SizedBox(height: 10),
                    const Text(
                      'Configure how customers reach out to your botanical boutique. Changes reflect globally across the platform.',
                      style: TextStyle(
                        fontSize: 13,
                        color: Color(0xFF7A8A9A),
                        height: 1.5,
                      ),
                    ),
                    const SizedBox(height: 22),

                    // PRIMARY COMMUNICATIONS
                    _buildCard(
                      icon: Icons.chat_bubble_outline,
                      title: 'Primary Communications',
                      children: [
                        _buildLabel('Support Email'),
                        const SizedBox(height: 8),
                        _buildTextField(
                          controller: _emailCtrl,
                          hint: 'supportcutekaya@gmail.com',
                          suffixIcon: Icons.alternate_email,
                        ),
                        const SizedBox(height: 16),
                        _buildLabel('Contact Number'),
                        const SizedBox(height: 8),
                        _buildTextField(
                          controller: _phoneCtrl,
                          hint: '+91 123456789',
                          suffixIcon: Icons.phone_outlined,
                        ),
                      ],
                    ),

                    const SizedBox(height: 14),

                    // REAL-TIME ASSISTANCE
                    _buildCard(
                      icon: Icons.desktop_windows_outlined,
                      title: 'Real-time Assistance',
                      subtitle:
                          'Enable customers to chat with experts during store hours.',
                      children: [
                        _buildToggleRow(
                          label: 'Live Chat Visibility',
                          value: _liveChatEnabled,
                          onChanged: (v) =>
                              setState(() => _liveChatEnabled = v),
                        ),
                      ],
                    ),

                    const SizedBox(height: 14),

                    // PHYSICAL ADDRESS
                    _buildCard(
                      icon: Icons.location_on_outlined,
                      title: 'Physical Address',
                      children: [
                        _buildLabel('Street & Studio'),
                        const SizedBox(height: 8),
                        _buildTextField(
                          controller: _streetCtrl,
                          hint: 'Ahmedabad',
                          maxLines: 2,
                        ),
                        const SizedBox(height: 16),
                        _buildLabel('City & Postal Code'),
                        const SizedBox(height: 8),
                        _buildTextField(
                          controller: _cityCtrl,
                          hint: 'San Francisco, CA 94107',
                        ),
                        const SizedBox(height: 12),
                        GestureDetector(
                          onTap: _onViewMap,
                          behavior: HitTestBehavior.opaque,
                          child: Row(
                            children: const [
                              Icon(
                                Icons.map_outlined,
                                color: Color(0xFF4A7C59),
                                size: 14,
                              ),
                              SizedBox(width: 6),
                              Text(
                                'View on Map',
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                  color: Color(0xFF4A7C59),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 14),

                    // SOCIAL MEDIA PRESENCE
                    Row(
                      children: [
                        const Icon(
                          Icons.share_outlined,
                          color: Color(0xFF0A1F33),
                          size: 16,
                        ),
                        const SizedBox(width: 8),
                        const Text(
                          'Social Media Presence',
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                            color: Color(0xFF0A1F33),
                          ),
                        ),
                        const Spacer(),
                        GestureDetector(
                          onTap: _onAddSocial,
                          behavior: HitTestBehavior.opaque,
                          child: Row(
                            children: const [
                              Icon(
                                Icons.add,
                                color: Color(0xFF4A7C59),
                                size: 14,
                              ),
                              SizedBox(width: 4),
                              Text(
                                'Add New',
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                  color: Color(0xFF4A7C59),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 24),

                    // SAVE CHANGES BUTTON
                    SizedBox(
                      width: double.infinity,
                      height: 52,
                      child: ElevatedButton.icon(
                        onPressed: _onSave,
                        icon: const Icon(
                          Icons.save_outlined,
                          color: Colors.white,
                          size: 18,
                        ),
                        label: const Text(
                          'Save Changes',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 0.5,
                            color: Colors.white,
                          ),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF0A1F33),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                          elevation: 0,
                        ),
                      ),
                    ),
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
      title: Text(title,
          style: TextStyle(
              fontSize: 14,
              fontWeight: active ? FontWeight.bold : FontWeight.w500,
              color: active
                  ? const Color(0xFF4A7C59)
                  : const Color(0xFF0A1F33))),
    );
  }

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

  Widget _buildAppBar(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      color: Colors.white,
      child: Row(
        children: [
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
          GestureDetector(
            onTap: () =>
                setState(() => _showSearchBar = !_showSearchBar),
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

  Widget _buildCard({
    required IconData icon,
    required String title,
    String? subtitle,
    required List<Widget> children,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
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
              Icon(icon, color: const Color(0xFF4A7C59), size: 16),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF0A1F33),
                  ),
                ),
              ),
            ],
          ),
          if (subtitle != null) ...[
            const SizedBox(height: 6),
            Text(
              subtitle,
              style: const TextStyle(
                fontSize: 12,
                color: Color(0xFF7A8A9A),
                height: 1.4,
              ),
            ),
          ],
          const SizedBox(height: 16),
          ...children,
        ],
      ),
    );
  }

  Widget _buildLabel(String text) {
    return Text(
      text,
      style: const TextStyle(
        fontSize: 11,
        fontWeight: FontWeight.w600,
        color: Color(0xFF7A8A9A),
        letterSpacing: 0.5,
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String hint,
    IconData? suffixIcon,
    int maxLines = 1,
  }) {
    return TextField(
      controller: controller,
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
        suffixIcon: suffixIcon != null
            ? Icon(
                suffixIcon,
                color: const Color(0xFF9EADBC),
                size: 18,
              )
            : null,
        filled: true,
        fillColor: const Color(0xFFF8FAFC),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: Color(0xFFE0E4E8)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: Color(0xFF0A1F33)),
        ),
      ),
    );
  }

  Widget _buildToggleRow({
    required String label,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: const Color(0xFFF8FAFC),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: const Color(0xFFE0E4E8)),
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(
              label,
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: Color(0xFF0A1F33),
              ),
            ),
          ),
          Switch(
            value: value,
            onChanged: onChanged,
            activeColor: Colors.white,
            activeTrackColor: const Color(0xFF4CAF50),
            inactiveThumbColor: Colors.white,
            inactiveTrackColor: const Color(0xFFD8DEE5),
          ),
        ],
      ),
    );
  }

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