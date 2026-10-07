import 'package:flutter/material.dart';
import 'dashboard.dart';
import 'catalog.dart';
import 'notification.dart';
import 'manage_customer.dart';
import 'profile.dart';

class ManageOrdersPage extends StatefulWidget {
  const ManageOrdersPage({super.key});

  @override
  State<ManageOrdersPage> createState() => _ManageOrdersPageState();
}

class _ManageOrdersPageState extends State<ManageOrdersPage> {
  // 🔹 Selected filter tab
  String _selectedFilter = 'ALL';

  // ✅ Search + search bar toggle
  String _searchQuery = '';
  bool _showSearchBar = false;
  final TextEditingController _searchCtrl = TextEditingController();

  // 🔹 Orders data
  final List<Map<String, String>> _orders = [
    {
      'orderId': '#CK-9928',
      'name': 'Eleanor Shellstrop',
      'date': 'Oct 24, 2023',
      'total': '₹412.00',
      'status': 'PROCESSING',
    },
    {
      'orderId': '#CK-9927',
      'name': 'Chidi Anagonye',
      'date': 'Oct 23, 2023',
      'total': '₹1,240.50',
      'status': 'PENDING',
    },
    {
      'orderId': '#CK-9925',
      'name': 'Tahani Al-Jamil',
      'date': 'Oct 22, 2023',
      'total': '₹89.99',
      'status': 'SHIPPED',
    },
    {
      'orderId': '#CK-9924',
      'name': 'Jason Mendoza',
      'date': 'Oct 22, 2023',
      'total': '₹235.00',
      'status': 'PROCESSING',
    },
  ];

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  // ✅ Filter + Search
  List<Map<String, String>> get _filteredOrders {
    return _orders.where((o) {
      final matchesFilter =
          _selectedFilter == 'ALL' || o['status'] == _selectedFilter;
      final matchesSearch = _searchQuery.isEmpty ||
          o['orderId']!.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          o['name']!.toLowerCase().contains(_searchQuery.toLowerCase());
      return matchesFilter && matchesSearch;
    }).toList();
  }

  // 🔹 Status color
  Color _statusColor(String status) {
    switch (status) {
      case 'PENDING':
        return const Color(0xFF9E9E9E);
      case 'PROCESSING':
        return const Color(0xFF7CB342);
      case 'SHIPPED':
        return const Color(0xFF2196F3);
      default:
        return const Color(0xFF9E9E9E);
    }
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

            // 🔹 HEADING + TOTAL
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 12),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  const Text(
                    'Manage Orders',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      fontStyle: FontStyle.italic,
                      color: Color(0xFF0A1F33),
                    ),
                  ),
                  const Spacer(),
                  Text(
                    '${_orders.length} TOTAL',
                    style: const TextStyle(
                      fontSize: 10.5,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF9EADBC),
                      letterSpacing: 1.0,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 14),

            _buildFilterTabs(),
            const SizedBox(height: 14),

            Expanded(
              child: _filteredOrders.isEmpty
                  ? const Center(
                      child: Text(
                        'No orders found',
                        style: TextStyle(
                          color: Color(0xFF7A8A9A),
                          fontSize: 14,
                        ),
                      ),
                    )
                  : ListView.builder(
                      padding:
                          const EdgeInsets.fromLTRB(20, 0, 20, 20),
                      itemCount: _filteredOrders.length,
                      itemBuilder: (context, index) {
                        return _buildOrderCard(_filteredOrders[index]);
                      },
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
            _drawerItem(Icons.shopping_bag_outlined, 'Orders', true, () {
              Navigator.pop(context);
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
          onChanged: (value) {
            setState(() => _searchQuery = value);
          },
          decoration: const InputDecoration(
            hintText: 'Search Order ID, Customer...',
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

  // ✅ APP BAR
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
            height: 30,
            width: 30,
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

  // 🔹 FILTER TABS
  Widget _buildFilterTabs() {
    final filters = ['ALL', 'PENDING', 'PROCESSING', 'SHIPPED'];

    return SizedBox(
      height: 36,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 20),
        itemCount: filters.length,
        itemBuilder: (context, index) {
          final filter = filters[index];
          final isActive = _selectedFilter == filter;

          return GestureDetector(
            onTap: () => setState(() => _selectedFilter = filter),
            child: Container(
              margin: EdgeInsets.only(
                  right: index == filters.length - 1 ? 0 : 20),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    filter,
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: isActive
                          ? const Color(0xFF0A1F33)
                          : const Color(0xFF9EADBC),
                      letterSpacing: 0.8,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Container(
                    height: 2,
                    width: 30,
                    color: isActive
                        ? const Color(0xFF0A1F33)
                        : Colors.transparent,
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  // 🔹 ORDER CARD
  Widget _buildOrderCard(Map<String, String> order) {
    final statusColor = _statusColor(order['status'] ?? '');

    return Container(
      margin: const EdgeInsets.only(bottom: 14),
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
              Text(
                order['orderId'] ?? '',
                style: const TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF7A8A9A),
                  letterSpacing: 0.5,
                ),
              ),
              const Spacer(),
              Container(
                padding: const EdgeInsets.symmetric(
                    horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: statusColor.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  order['status'] ?? '',
                  style: TextStyle(
                    fontSize: 9,
                    fontWeight: FontWeight.bold,
                    color: statusColor,
                    letterSpacing: 0.8,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            order['name'] ?? '',
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.bold,
              color: Color(0xFF0A1F33),
            ),
          ),
          const SizedBox(height: 14),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'DATE',
                    style: TextStyle(
                      fontSize: 9,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF9EADBC),
                      letterSpacing: 0.8,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    order['date'] ?? '',
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF0A1F33),
                    ),
                  ),
                ],
              ),
              const Spacer(),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  const Text(
                    'TOTAL',
                    style: TextStyle(
                      fontSize: 9,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF9EADBC),
                      letterSpacing: 0.8,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    order['total'] ?? '',
                    style: const TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF0A1F33),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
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
            active: true,
            onTap: () {},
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