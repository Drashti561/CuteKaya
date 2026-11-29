import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import 'dashboard.dart';
import 'catalog.dart';
import 'notification.dart';
import 'manage_orders.dart';
import 'profile.dart';
import 'marketing_coupons.dart';
import 'customer_reviews.dart';

class ManageCustomerPage extends StatefulWidget {
  const ManageCustomerPage({super.key});

  @override
  State<ManageCustomerPage> createState() => _ManageCustomerPageState();
}

class _ManageCustomerPageState extends State<ManageCustomerPage> {
  static const String baseUrl = 'http://10.223.145.201/cashfree_api/';

  static const Color navy = Color(0xFF0A1F33);
  static const Color background = Color(0xFFF7F8FA);

  List<Map<String, dynamic>> _customers = [];

  bool _isLoading = true;
  bool _isAdding = false;
  String _searchQuery = '';

  final TextEditingController _searchCtrl = TextEditingController();

  @override
  void initState() {
    super.initState();
    fetchCustomers();
  }

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  // ================= FETCH CUSTOMERS =================

  Future<void> fetchCustomers() async {
    if (!mounted) return;

    setState(() => _isLoading = true);

    try {
      final response = await http.get(Uri.parse('${baseUrl}get_customers.php'));

      final result = jsonDecode(response.body);

      if (response.statusCode == 200 && result['success'] == true) {
        final List data = result['data'] ?? [];

        if (!mounted) return;

        setState(() {
          _customers = data
              .map((item) => Map<String, dynamic>.from(item))
              .toList();
          _isLoading = false;
        });
      } else {
        if (!mounted) return;

        setState(() => _isLoading = false);
        showMessage(result['message'] ?? 'Failed to load customers');
      }
    } catch (e) {
      if (!mounted) return;

      setState(() => _isLoading = false);
      showMessage('Unable to connect to server');
    }
  }

  // ================= FILTER CUSTOMERS =================

  List<Map<String, dynamic>> get filteredCustomers {
    if (_searchQuery.trim().isEmpty) return _customers;

    final query = _searchQuery.toLowerCase().trim();

    return _customers.where((customer) {
      final name = (customer['full_name'] ?? '').toString().toLowerCase();
      final email = (customer['email'] ?? '').toString().toLowerCase();
      final mobile = (customer['mobile'] ?? '').toString().toLowerCase();
      final id = (customer['user_id'] ?? '').toString();

      return name.contains(query) ||
          email.contains(query) ||
          mobile.contains(query) ||
          id.contains(query);
    }).toList();
  }

  // ================= ADD CUSTOMER DIALOG =================

  void showAddCustomerDialog() {
    final nameCtrl = TextEditingController();
    final emailCtrl = TextEditingController();
    final mobileCtrl = TextEditingController();
    final passwordCtrl = TextEditingController(text: '123456');

    bool passwordVisible = false;
    bool dialogLoading = false;

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (dialogContext, dialogSetState) {
            final screenHeight = MediaQuery.of(dialogContext).size.height;
            final keyboardHeight = MediaQuery.of(
              dialogContext,
            ).viewInsets.bottom;

            return Dialog(
              insetPadding: const EdgeInsets.symmetric(
                horizontal: 18,
                vertical: 16,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
              ),
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  maxWidth: 450,
                  maxHeight: screenHeight - keyboardHeight - 32,
                ),
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(18),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // HEADER
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(9),
                            decoration: BoxDecoration(
                              color: navy.withOpacity(0.08),
                              borderRadius: BorderRadius.circular(9),
                            ),
                            child: const Icon(
                              Icons.person_add_alt_1,
                              color: navy,
                            ),
                          ),
                          const SizedBox(width: 10),
                          const Expanded(
                            child: Text(
                              'Add Customer',
                              style: TextStyle(
                                color: navy,
                                fontWeight: FontWeight.bold,
                                fontSize: 18,
                              ),
                            ),
                          ),
                          IconButton(
                            onPressed: dialogLoading
                                ? null
                                : () => Navigator.pop(dialogContext),
                            icon: const Icon(Icons.close, color: navy),
                          ),
                        ],
                      ),

                      const SizedBox(height: 3),

                      const Text(
                        'Enter customer details below',
                        style: TextStyle(fontSize: 12, color: Colors.grey),
                      ),

                      const SizedBox(height: 18),

                      // FULL NAME
                      TextField(
                        controller: nameCtrl,
                        textCapitalization: TextCapitalization.words,
                        decoration: inputDecoration(
                          'Full Name',
                          Icons.person_outline,
                        ),
                      ),

                      const SizedBox(height: 12),

                      // EMAIL
                      TextField(
                        controller: emailCtrl,
                        keyboardType: TextInputType.emailAddress,
                        decoration: inputDecoration(
                          'Email Address',
                          Icons.email_outlined,
                        ),
                      ),

                      const SizedBox(height: 12),

                      // MOBILE
                      TextField(
                        controller: mobileCtrl,
                        keyboardType: TextInputType.phone,
                        maxLength: 10,
                        decoration: inputDecoration(
                          'Mobile Number',
                          Icons.phone_outlined,
                        ),
                      ),

                      const SizedBox(height: 4),

                      // PASSWORD
                      TextField(
                        controller: passwordCtrl,
                        obscureText: !passwordVisible,
                        decoration:
                            inputDecoration(
                              'Password',
                              Icons.lock_outline,
                            ).copyWith(
                              suffixIcon: IconButton(
                                icon: Icon(
                                  passwordVisible
                                      ? Icons.visibility_off
                                      : Icons.visibility,
                                  color: navy,
                                ),
                                onPressed: () {
                                  dialogSetState(() {
                                    passwordVisible = !passwordVisible;
                                  });
                                },
                              ),
                            ),
                      ),

                      const SizedBox(height: 20),

                      // BUTTONS
                      Row(
                        children: [
                          Expanded(
                            child: OutlinedButton(
                              onPressed: dialogLoading
                                  ? null
                                  : () => Navigator.pop(dialogContext),
                              style: OutlinedButton.styleFrom(
                                foregroundColor: navy,
                                side: const BorderSide(color: navy),
                                padding: const EdgeInsets.symmetric(
                                  vertical: 12,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8),
                                ),
                              ),
                              child: const Text('Cancel'),
                            ),
                          ),

                          const SizedBox(width: 10),

                          Expanded(
                            child: ElevatedButton(
                              onPressed: dialogLoading
                                  ? null
                                  : () async {
                                      final name = nameCtrl.text.trim();
                                      final email = emailCtrl.text.trim();
                                      final mobile = mobileCtrl.text.trim();
                                      final password = passwordCtrl.text.trim();

                                      if (name.isEmpty ||
                                          email.isEmpty ||
                                          mobile.isEmpty ||
                                          password.isEmpty) {
                                        showMessage('Please fill all fields');
                                        return;
                                      }

                                      if (!email.contains('@') ||
                                          !email.contains('.')) {
                                        showMessage('Enter valid email');
                                        return;
                                      }

                                      if (mobile.length != 10 ||
                                          int.tryParse(mobile) == null) {
                                        showMessage(
                                          'Enter valid 10 digit mobile',
                                        );
                                        return;
                                      }

                                      if (password.length < 6) {
                                        showMessage(
                                          'Password must be at least 6 characters',
                                        );
                                        return;
                                      }

                                      dialogSetState(() {
                                        dialogLoading = true;
                                      });

                                      setState(() {
                                        _isAdding = true;
                                      });

                                      final success = await addCustomer(
                                        name,
                                        email,
                                        mobile,
                                        password,
                                      );

                                      if (!mounted) return;

                                      setState(() {
                                        _isAdding = false;
                                      });

                                      if (success) {
                                        Navigator.pop(dialogContext);
                                        await fetchCustomers();
                                      } else {
                                        dialogSetState(() {
                                          dialogLoading = false;
                                        });
                                      }
                                    },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: navy,
                                foregroundColor: Colors.white,
                                padding: const EdgeInsets.symmetric(
                                  vertical: 12,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8),
                                ),
                              ),
                              child: dialogLoading
                                  ? const SizedBox(
                                      height: 17,
                                      width: 17,
                                      child: CircularProgressIndicator(
                                        color: Colors.white,
                                        strokeWidth: 2,
                                      ),
                                    )
                                  : const Text(
                                      'Add Customer',
                                      style: TextStyle(fontSize: 12),
                                    ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        );
      },
    ).then((_) {
      nameCtrl.dispose();
      emailCtrl.dispose();
      mobileCtrl.dispose();
      passwordCtrl.dispose();
    });
  }

  // ================= INPUT DECORATION =================

  InputDecoration inputDecoration(String label, IconData icon) {
    return InputDecoration(
      labelText: label,
      prefixIcon: Icon(icon, color: navy, size: 20),
      filled: true,
      fillColor: const Color(0xFFF8F9FA),
      counterText: '',
      contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 13),
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(9)),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(9),
        borderSide: const BorderSide(color: Color(0xFFE3E7EB)),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(9),
        borderSide: const BorderSide(color: navy, width: 1.5),
      ),
    );
  }

  // ================= ADD CUSTOMER API =================

  Future<bool> addCustomer(
    String name,
    String email,
    String mobile,
    String password,
  ) async {
    try {
      final response = await http.post(
        Uri.parse('${baseUrl}add_customer.php'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'full_name': name,
          'email': email,
          'mobile': mobile,
          'password': password,
        }),
      );

      final result = jsonDecode(response.body);

      if (response.statusCode == 200 && result['success'] == true) {
        showMessage('Customer added successfully');
        return true;
      } else {
        showMessage(result['message'] ?? 'Failed to add customer');
        return false;
      }
    } catch (e) {
      showMessage('Unable to connect to server');
      return false;
    }
  }

  // ================= UPDATE CUSTOMER =================

  Future<void> updateCustomer(int userId, String name) async {
    try {
      final response = await http.post(
        Uri.parse('${baseUrl}update_customer.php'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({'user_id': userId, 'full_name': name}),
      );

      final result = jsonDecode(response.body);

      if (response.statusCode == 200 && result['success'] == true) {
        showMessage('Customer updated successfully');
        await fetchCustomers();
      } else {
        showMessage(result['message'] ?? 'Update failed');
      }
    } catch (e) {
      showMessage('Unable to update customer');
    }
  }

  // ================= MESSAGE =================

  void showMessage(String message) {
    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: navy,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  // ================= INITIAL =================

  String getInitial(String name) {
    if (name.trim().isEmpty) return 'C';
    return name.trim()[0].toUpperCase();
  }

  // ================= DATE =================

  String formatDate(dynamic value) {
    if (value == null || value.toString().isEmpty) return 'N/A';

    try {
      final date = DateTime.parse(value.toString());

      return '${date.day.toString().padLeft(2, '0')}/'
          '${date.month.toString().padLeft(2, '0')}/'
          '${date.year}';
    } catch (_) {
      return value.toString();
    }
  }

  // ================= EDIT CUSTOMER =================

  void editCustomer(Map<String, dynamic> customer) {
    final controller = TextEditingController(
      text: customer['full_name']?.toString() ?? '',
    );

    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text(
            'Edit Customer',
            style: TextStyle(color: navy, fontWeight: FontWeight.bold),
          ),
          content: TextField(
            controller: controller,
            textCapitalization: TextCapitalization.words,
            decoration: const InputDecoration(
              labelText: 'Customer Name',
              border: OutlineInputBorder(),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: navy,
                foregroundColor: Colors.white,
              ),
              onPressed: () {
                final name = controller.text.trim();

                if (name.isEmpty) {
                  showMessage('Please enter customer name');
                  return;
                }

                final userId = int.tryParse(customer['user_id'].toString());

                if (userId == null) {
                  showMessage('Invalid customer ID');
                  return;
                }

                Navigator.pop(dialogContext);
                updateCustomer(userId, name);
              },
              child: const Text('Save'),
            ),
          ],
        );
      },
    ).then((_) {
      controller.dispose();
    });
  }

  // ================= CUSTOMER CARD =================

  Widget customerCard(Map<String, dynamic> customer) {
    final name = customer['full_name']?.toString() ?? 'Customer';
    final email = customer['email']?.toString() ?? 'No email';
    final mobile = customer['mobile']?.toString() ?? '';
    final id = customer['user_id']?.toString() ?? '';
    final joined = formatDate(customer['created_at']);

    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: Colors.grey.shade200),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 26,
                backgroundColor: navy.withOpacity(0.10),
                child: Text(
                  getInitial(name),
                  style: const TextStyle(
                    color: navy,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                        color: navy,
                      ),
                    ),
                    Text(
                      'Customer #$id',
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey.shade600,
                      ),
                    ),
                  ],
                ),
              ),
              IconButton(
                onPressed: () => editCustomer(customer),
                icon: const Icon(Icons.edit_outlined, color: navy),
                tooltip: 'Edit Customer',
              ),
            ],
          ),
          const Divider(height: 24),
          Row(
            children: [
              const Icon(Icons.email_outlined, size: 17, color: navy),
              const SizedBox(width: 8),
              Expanded(
                child: Text(email, style: const TextStyle(fontSize: 12)),
              ),
            ],
          ),
          if (mobile.isNotEmpty) ...[
            const SizedBox(height: 10),
            Row(
              children: [
                const Icon(Icons.phone_outlined, size: 17, color: navy),
                const SizedBox(width: 8),
                Text(mobile, style: const TextStyle(fontSize: 12)),
              ],
            ),
          ],
          const SizedBox(height: 10),
          Row(
            children: [
              const Icon(Icons.calendar_today_outlined, size: 17, color: navy),
              const SizedBox(width: 8),
              Text('Joined $joined', style: const TextStyle(fontSize: 12)),
            ],
          ),
        ],
      ),
    );
  }

  // ================= NAVIGATION =================

  void navigateTo(Widget page) {
    Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => page));
  }

  void openNotifications() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const NotificationPage()),
    );
  }

  void openCoupons() {
    Navigator.pop(context);
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const MarketingCouponsPage()),
    );
  }

  void openReviews() {
    Navigator.pop(context);
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const CustomerReviewsPage()),
    );
  }

  // ================= DRAWER ITEM =================

  Widget drawerItem(
    IconData icon,
    String title,
    VoidCallback onTap, {
    bool selected = false,
  }) {
    return ListTile(
      dense: false,
      minVerticalPadding: 12,
      selected: selected,
      selectedTileColor: const Color(0xFFE9EDF1),
      leading: Icon(icon, color: navy, size: 24),
      title: Text(
        title,
        style: TextStyle(
          color: navy,
          fontWeight: selected ? FontWeight.bold : FontWeight.w500,
          fontSize: 16,
          fontFamily: 'Georgia',
        ),
      ),
      onTap: onTap,
    );
  }

  // ================= LOGOUT =================

  Future<void> logout() async {
    Navigator.pop(context);

    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('admin_id');

    if (!mounted) return;

    Navigator.pushNamedAndRemoveUntil(
      context,
      '/select_role',
      (route) => false,
    );
  }

  // ================= DRAWER =================

  Widget buildDrawer() {
    return Drawer(
      backgroundColor: Colors.white,
      child: SafeArea(
        child: Column(
          children: [
            // DRAWER HEADER - PROFILE STYLE
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 22),
              color: navy,
              child: Column(
                children: [
                  Image.asset(
                    'assets/images/logo.png',
                    height: 60,
                    width: 60,
                    fit: BoxFit.contain,
                    errorBuilder: (_, __, ___) =>
                        const Icon(Icons.spa, color: Colors.white, size: 50),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'CuteKaya Admin',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 19,
                      fontWeight: FontWeight.bold,
                      fontFamily: 'Georgia',
                    ),
                  ),
                  const SizedBox(height: 3),
                  const Text(
                    'Management Panel',
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 12,
                      fontFamily: 'Georgia',
                    ),
                  ),
                ],
              ),
            ),

            // SCROLLABLE MENU - OVERFLOW FIX
            Expanded(
              child: ListView(
                padding: EdgeInsets.zero,
                children: [
                  drawerItem(Icons.dashboard_outlined, 'Dashboard', () {
                    Navigator.pop(context);
                    navigateTo(const DashboardPage());
                  }),
                  drawerItem(Icons.inventory_2_outlined, 'Products', () {
                    Navigator.pop(context);
                    navigateTo(const CatalogPage());
                  }),
                  drawerItem(Icons.shopping_bag_outlined, 'Orders', () {
                    Navigator.pop(context);
                    navigateTo(const ManageOrdersPage());
                  }),
                  drawerItem(Icons.people_outline, 'Customers', () {
                    Navigator.pop(context);
                  }, selected: true),
                  drawerItem(Icons.notifications_none, 'Notifications', () {
                    Navigator.pop(context);
                    openNotifications();
                  }),
                  drawerItem(
                    Icons.local_offer_outlined,
                    'Coupons',
                    openCoupons,
                  ),
                  drawerItem(Icons.reviews_outlined, 'Reviews', openReviews),
                  drawerItem(Icons.person_outline, 'Profile', () {
                    Navigator.pop(context);
                    navigateTo(const ProfilePage());
                  }),

                  const Divider(),

                  ListTile(
                    leading: const Icon(
                      Icons.logout,
                      color: Colors.red,
                      size: 24,
                    ),
                    title: const Text(
                      'Logout',
                      style: TextStyle(
                        color: Colors.red,
                        fontSize: 16,
                        fontFamily: 'Georgia',
                      ),
                    ),
                    onTap: logout,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ================= HEADER =================

  PreferredSizeWidget buildHeader() {
    return AppBar(
      backgroundColor: Colors.white,
      foregroundColor: navy,
      elevation: 0,
      toolbarHeight: 44,
      titleSpacing: 0,
      title: Row(
        children: [
          Image.asset(
            'assets/images/logo.png',
            height: 27,
            width: 27,
            errorBuilder: (_, __, ___) =>
                const Icon(Icons.spa, color: navy, size: 22),
          ),
          const SizedBox(width: 5),
          const Text(
            'CuteKaya',
            style: TextStyle(
              color: navy,
              fontWeight: FontWeight.w600,
              fontSize: 15,
              fontFamily: 'Georgia',
            ),
          ),
        ],
      ),
      actions: [
        IconButton(
          icon: const Icon(Icons.notifications_none, size: 19),
          onPressed: openNotifications,
        ),
        IconButton(
          icon: const Icon(Icons.refresh, size: 19),
          onPressed: fetchCustomers,
          tooltip: 'Refresh',
        ),
      ],
    );
  }

  // ================= MAIN UI =================

  @override
  Widget build(BuildContext context) {
    final visibleCustomers = filteredCustomers;

    return Scaffold(
      backgroundColor: background,
      drawer: buildDrawer(),
      appBar: buildHeader(),

      // BODY
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              // TOTAL CUSTOMERS
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: navy,
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.people, color: Colors.white, size: 32),
                    const SizedBox(width: 14),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Total Customers',
                          style: TextStyle(color: Colors.white70),
                        ),
                        Text(
                          _customers.length.toString(),
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 25,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 15),

              // ADD CUSTOMER BUTTON
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: _isAdding ? null : showAddCustomerDialog,
                  icon: const Icon(Icons.person_add_alt_1),
                  label: const Text('Add Customer'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: navy,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 15),

              // SEARCH
              TextField(
                controller: _searchCtrl,
                onChanged: (value) {
                  setState(() => _searchQuery = value);
                },
                decoration: InputDecoration(
                  hintText: 'Search customers...',
                  prefixIcon: const Icon(Icons.search, color: navy),
                  suffixIcon: _searchQuery.isNotEmpty
                      ? IconButton(
                          icon: const Icon(Icons.close, color: navy),
                          onPressed: () {
                            _searchCtrl.clear();
                            setState(() => _searchQuery = '');
                          },
                        )
                      : null,
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),

              const SizedBox(height: 16),

              // CUSTOMER LIST
              Expanded(
                child: _isLoading
                    ? const Center(
                        child: CircularProgressIndicator(color: navy),
                      )
                    : visibleCustomers.isEmpty
                    ? Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.people_outline,
                              size: 60,
                              color: Colors.grey.shade400,
                            ),
                            const SizedBox(height: 12),
                            Text(
                              _searchQuery.isEmpty
                                  ? 'No customers found'
                                  : 'No matching customers',
                              style: TextStyle(color: Colors.grey.shade600),
                            ),
                            const SizedBox(height: 12),
                            ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: navy,
                                foregroundColor: Colors.white,
                              ),
                              onPressed: fetchCustomers,
                              child: const Text('Refresh'),
                            ),
                          ],
                        ),
                      )
                    : RefreshIndicator(
                        onRefresh: fetchCustomers,
                        color: navy,
                        child: ListView.builder(
                          physics: const AlwaysScrollableScrollPhysics(),
                          itemCount: visibleCustomers.length,
                          itemBuilder: (context, index) {
                            return customerCard(visibleCustomers[index]);
                          },
                        ),
                      ),
              ),
            ],
          ),
        ),
      ),

      // BOTTOM NAVIGATION
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 3,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: navy,
        unselectedItemColor: Colors.grey,
        backgroundColor: Colors.white,
        selectedFontSize: 11,
        unselectedFontSize: 10,
        onTap: (index) {
          switch (index) {
            case 0:
              navigateTo(const DashboardPage());
              break;
            case 1:
              navigateTo(const CatalogPage());
              break;
            case 2:
              navigateTo(const ManageOrdersPage());
              break;
            case 3:
              break;
            case 4:
              navigateTo(const ProfilePage());
              break;
          }
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.dashboard_outlined),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.inventory_2_outlined),
            label: 'Catalog',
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
