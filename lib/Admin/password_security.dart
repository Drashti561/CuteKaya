import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import 'dashboard.dart';
import 'catalog.dart';
import 'notification.dart';
import 'manage_orders.dart';
import 'manage_customer.dart';
import 'profile.dart';
import 'marketing_coupons.dart';
import 'customer_reviews.dart';

class PasswordSecurityPage extends StatefulWidget {
  const PasswordSecurityPage({super.key});

  @override
  State<PasswordSecurityPage> createState() => _PasswordSecurityPageState();
}

class _PasswordSecurityPageState extends State<PasswordSecurityPage> {
  final TextEditingController _currentCtrl = TextEditingController();
  final TextEditingController _newCtrl = TextEditingController();
  final TextEditingController _confirmCtrl = TextEditingController();

  final Color navy = const Color(0xFF0A1F33);
  final Color green = const Color(0xFF4A7C59);
  final Color background = const Color(0xFFF7F8FA);

  bool _showCurrent = false;
  bool _showNew = false;
  bool _showConfirm = false;

  String? _currentError;
  String? _newError;
  String? _confirmError;

  bool _isLoading = false;

  final String apiUrl =
      'http://10.223.145.201/cashfree_api/change_admin_password.php';

  @override
  void dispose() {
    _currentCtrl.dispose();
    _newCtrl.dispose();
    _confirmCtrl.dispose();
    super.dispose();
  }

  // ================= UPDATE PASSWORD =================

  Future<void> _onUpdatePressed() async {
    setState(() {
      _currentError = null;
      _newError = null;
      _confirmError = null;
    });

    bool hasError = false;

    if (_currentCtrl.text.trim().isEmpty) {
      _currentError = 'Please fill current password';
      hasError = true;
    }

    if (_newCtrl.text.isEmpty) {
      _newError = 'Please fill new password';
      hasError = true;
    } else if (_newCtrl.text.length < 8) {
      _newError = 'Password must be at least 8 characters';
      hasError = true;
    }

    if (_confirmCtrl.text.isEmpty) {
      _confirmError = 'Please confirm new password';
      hasError = true;
    } else if (_confirmCtrl.text != _newCtrl.text) {
      _confirmError = 'Passwords do not match';
      hasError = true;
    }

    if (hasError) {
      setState(() {});
      return;
    }

    if (_currentCtrl.text == _newCtrl.text) {
      setState(() {
        _newError = 'New password must be different from current password';
      });
      return;
    }

    setState(() => _isLoading = true);

    try {
      final prefs = await SharedPreferences.getInstance();
      final adminId = prefs.getInt('admin_id');

      if (adminId == null || adminId <= 0) {
        if (!mounted) return;

        setState(() {
          _isLoading = false;
          _currentError = 'Admin session not found. Please login again.';
        });
        return;
      }

      final response = await http.post(
        Uri.parse(apiUrl),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'admin_id': adminId,
          'current_password': _currentCtrl.text,
          'new_password': _newCtrl.text,
          'confirm_password': _confirmCtrl.text,
        }),
      );

      final responseData = jsonDecode(response.body);

      if (!mounted) return;

      if (response.statusCode == 200 && responseData['success'] == true) {
        setState(() {
          _currentCtrl.clear();
          _newCtrl.clear();
          _confirmCtrl.clear();

          _currentError = null;
          _newError = null;
          _confirmError = null;
        });

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: const Text('Password updated successfully!'),
            backgroundColor: green,
            behavior: SnackBarBehavior.floating,
          ),
        );
      } else {
        setState(() {
          _currentError = responseData['message'] ?? 'Password update failed';
        });
      }
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('Server connection failed. Please try again.'),
          backgroundColor: Colors.red.shade700,
          behavior: SnackBarBehavior.floating,
        ),
      );
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  // ================= NAVIGATION =================

  void _openPage(Widget page) {
    Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => page));
  }

  void _navigateBottom(int index) {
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
  }

  // ================= HEADER =================

  Widget _buildAppBar() {
    return Container(
      height: 48,
      color: Colors.white,
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: Row(
        children: [
          Builder(
            builder: (context) => IconButton(
              onPressed: () => Scaffold.of(context).openDrawer(),
              padding: EdgeInsets.zero,
              constraints: const BoxConstraints(minWidth: 30, minHeight: 35),
              icon: Icon(Icons.menu, color: navy, size: 19),
            ),
          ),
          const SizedBox(width: 5),
          Image.asset(
            'assets/images/logo.png',
            height: 28,
            width: 28,
            fit: BoxFit.contain,
            errorBuilder: (_, __, ___) =>
                Icon(Icons.spa, size: 23, color: green),
          ),
          const SizedBox(width: 7),
          Text(
            'CuteKaya',
            style: TextStyle(
              color: navy,
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),
          const Spacer(),
          IconButton(
            onPressed: () {},
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints(minWidth: 32, minHeight: 35),
            icon: Icon(Icons.notifications_none, color: navy, size: 19),
          ),
          IconButton(
            onPressed: () {},
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints(minWidth: 32, minHeight: 35),
            icon: Icon(Icons.search, color: navy, size: 19),
          ),
        ],
      ),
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
              padding: const EdgeInsets.symmetric(vertical: 22),
              child: Column(
                children: [
                  Image.asset(
                    'assets/images/logo.png',
                    height: 55,
                    width: 55,
                    errorBuilder: (_, __, ___) =>
                        const Icon(Icons.spa, color: Colors.white, size: 45),
                  ),
                  const SizedBox(height: 7),
                  const Text(
                    'CuteKaya Admin',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                    ),
                  ),
                  const SizedBox(height: 3),
                  const Text(
                    'Management Panel',
                    style: TextStyle(color: Colors.white70, fontSize: 12),
                  ),
                ],
              ),
            ),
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
                    Icons.notifications_none,
                    'Notifications',
                    const NotificationPage(),
                  ),
                  _drawerItem(
                    Icons.local_offer_outlined,
                    'Coupons',
                    const MarketingCouponsPage(),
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
                    selected: true,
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
      dense: true,
      leading: Icon(icon, color: selected ? green : navy, size: 21),
      title: Text(
        title,
        style: TextStyle(
          color: selected ? green : navy,
          fontSize: 14,
          fontWeight: selected ? FontWeight.bold : FontWeight.w500,
        ),
      ),
      selected: selected,
      selectedTileColor: green.withOpacity(0.10),
      onTap: () {
        Navigator.pop(context);
        if (!selected) _openPage(page);
      },
    );
  }

  // ================= PASSWORD HINT =================

  Widget _buildPasswordHint() {
    final len = _newCtrl.text.length;
    final isOk = len >= 8;

    return Padding(
      padding: const EdgeInsets.only(left: 3, top: 3),
      child: Row(
        children: [
          Icon(
            isOk ? Icons.check_circle_outline : Icons.info_outline,
            size: 12,
            color: isOk ? green : Colors.red.shade600,
          ),
          const SizedBox(width: 5),
          Expanded(
            child: Text(
              'Password must be at least 8 characters',
              style: TextStyle(
                fontSize: 9.5,
                color: isOk ? green : Colors.red.shade600,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ================= LABEL =================

  Widget _buildLabel(String text) {
    return Text(
      text,
      style: TextStyle(
        fontSize: 9,
        fontWeight: FontWeight.w600,
        color: Colors.grey.shade700,
        letterSpacing: 0.6,
      ),
    );
  }

  // ================= PASSWORD FIELD =================

  Widget _buildPasswordField({
    required TextEditingController controller,
    required String hint,
    required bool show,
    required VoidCallback onToggle,
    Function(String)? onChanged,
    String? errorText,
  }) {
    final hasError = errorText != null;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          height: 38,
          child: TextField(
            controller: controller,
            obscureText: !show,
            onChanged: onChanged,
            style: TextStyle(fontSize: 11, color: navy),
            decoration: InputDecoration(
              hintText: hint,
              hintStyle: const TextStyle(
                color: Color(0xFF9EADBC),
                fontSize: 11,
              ),
              suffixIcon: IconButton(
                onPressed: onToggle,
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(minWidth: 35, minHeight: 35),
                icon: Icon(
                  show
                      ? Icons.visibility_outlined
                      : Icons.visibility_off_outlined,
                  color: const Color(0xFF7A8A9A),
                  size: 15,
                ),
              ),
              contentPadding: const EdgeInsets.symmetric(
                vertical: 8,
                horizontal: 10,
              ),
              filled: true,
              fillColor: hasError ? const Color(0xFFFEF2F2) : Colors.white,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(5),
                borderSide: BorderSide(
                  color: hasError ? Colors.red : const Color(0xFFE0E4E8),
                ),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(5),
                borderSide: BorderSide(
                  color: hasError ? Colors.red : const Color(0xFFE0E4E8),
                ),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(5),
                borderSide: BorderSide(
                  color: hasError ? Colors.red : green,
                  width: 1.2,
                ),
              ),
            ),
          ),
        ),
        if (hasError) ...[
          const SizedBox(height: 3),
          Text(
            errorText,
            style: const TextStyle(fontSize: 9, color: Colors.red),
          ),
        ],
      ],
    );
  }

  // ================= FORM CARD =================

  Widget _buildFormCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(9),
        border: Border.all(color: const Color(0xFFEEEEEE)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.025),
            blurRadius: 7,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildLabel('CURRENT PASSWORD'),
          const SizedBox(height: 5),
          _buildPasswordField(
            controller: _currentCtrl,
            hint: '••••••••',
            show: _showCurrent,
            onToggle: () => setState(() => _showCurrent = !_showCurrent),
            errorText: _currentError,
          ),
          const SizedBox(height: 12),

          _buildLabel('NEW PASSWORD'),
          const SizedBox(height: 5),
          _buildPasswordField(
            controller: _newCtrl,
            hint: 'Min. 8 characters',
            show: _showNew,
            onToggle: () => setState(() => _showNew = !_showNew),
            errorText: _newError,
            onChanged: (val) {
              setState(() {
                _newError = null;
                if (_confirmCtrl.text.isNotEmpty && _confirmCtrl.text != val) {
                  _confirmError = 'Passwords do not match';
                } else {
                  _confirmError = null;
                }
              });
            },
          ),

          const SizedBox(height: 5),
          _buildPasswordHint(),
          const SizedBox(height: 12),

          _buildLabel('CONFIRM NEW PASSWORD'),
          const SizedBox(height: 5),
          _buildPasswordField(
            controller: _confirmCtrl,
            hint: '••••••••',
            show: _showConfirm,
            onToggle: () => setState(() => _showConfirm = !_showConfirm),
            errorText: _confirmError,
            onChanged: (val) {
              setState(() {
                if (val.isEmpty) {
                  _confirmError = null;
                } else if (val != _newCtrl.text) {
                  _confirmError = 'Passwords do not match';
                } else {
                  _confirmError = null;
                }
              });
            },
          ),
          const SizedBox(height: 12),

          SizedBox(
            height: 38,
            width: double.infinity,
            child: ElevatedButton(
              onPressed: _isLoading ? null : _onUpdatePressed,
              style: ElevatedButton.styleFrom(
                backgroundColor: navy,
                foregroundColor: Colors.white,
                elevation: 0,
                padding: EdgeInsets.zero,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(5),
                ),
              ),
              child: _isLoading
                  ? const SizedBox(
                      height: 16,
                      width: 16,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: Colors.white,
                      ),
                    )
                  : const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.shield_outlined, size: 13),
                        SizedBox(width: 5),
                        Text(
                          'UPDATE PASSWORD',
                          style: TextStyle(
                            fontSize: 9.5,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 0.7,
                          ),
                        ),
                      ],
                    ),
            ),
          ),
        ],
      ),
    );
  }

  // ================= BODY =================

  Widget _buildBody() {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Password Security',
            style: TextStyle(
              fontSize: 21,
              fontWeight: FontWeight.w600,
              color: navy,
            ),
          ),
          const SizedBox(height: 5),
          Text(
            'Maintain the integrity of your administrative account with regular password updates and robust security standards.',
            style: TextStyle(
              fontSize: 10.5,
              color: const Color(0xFF7A8A9A),
              height: 1.45,
            ),
          ),
          const SizedBox(height: 14),
          _buildFormCard(),
        ],
      ),
    );
  }

  // ================= BOTTOM NAVIGATION =================

  Widget _buildBottomNav() {
    return BottomNavigationBar(
      currentIndex: 4,
      type: BottomNavigationBarType.fixed,
      backgroundColor: Colors.white,
      selectedItemColor: green,
      unselectedItemColor: Colors.grey,
      selectedFontSize: 9,
      unselectedFontSize: 8,
      iconSize: 17,
      onTap: _navigateBottom,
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

  // ================= BUILD =================

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: background,
      drawer: _buildDrawer(),
      body: SafeArea(
        child: Column(
          children: [
            _buildAppBar(),
            Expanded(child: _buildBody()),
          ],
        ),
      ),
      bottomNavigationBar: _buildBottomNav(),
    );
  }
}
