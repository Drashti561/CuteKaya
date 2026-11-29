import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:image_picker/image_picker.dart';

import 'password_security.dart';
import 'package:cutekaya/screens/select_role_screen.dart';

import 'dashboard.dart';
import 'catalog.dart';
import 'notification.dart';
import 'manage_orders.dart';
import 'manage_customer.dart';
import 'marketing_coupons.dart';
import 'customer_reviews.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  static const String baseUrl = 'http://10.223.145.201/cashfree_api/';

  static const Color navy = Color(0xFF0A1F33);
  static const Color green = Color(0xFF4A7C59);
  static const Color bg = Color(0xFFF7F8FA);
  static const Color grey = Color(0xFF7A8794);

  int adminId = 0;

  bool isLoading = true;
  bool isEditing = false;
  bool isSaving = false;
  bool isUploadingImage = false;
  bool showSearch = false;

  File? selectedImage;
  String savedImage = '';

  final ImagePicker picker = ImagePicker();

  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final searchController = TextEditingController();

  String originalName = '';
  String originalEmail = '';

  @override
  void initState() {
    super.initState();
    loadProfile();
  }

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    searchController.dispose();
    super.dispose();
  }

  // LOAD ADMIN PROFILE
  Future<void> loadProfile() async {
    final prefs = await SharedPreferences.getInstance();
    adminId = prefs.getInt('admin_id') ?? 0;

    if (adminId <= 0) {
      if (mounted) {
        setState(() => isLoading = false);
        showMessage('Admin login required');
      }
      return;
    }

    try {
      final response = await http.get(
        Uri.parse('${baseUrl}get_admin_profile.php?admin_id=$adminId'),
      );

      debugPrint('PROFILE RESPONSE: ${response.body}');

      final result = jsonDecode(response.body);

      if (response.statusCode == 200 &&
          result['success'] == true &&
          result['data'] != null) {
        final data = result['data'];

        if (!mounted) return;

        setState(() {
          nameController.text = data['admin_name']?.toString() ?? '';
          emailController.text = data['email']?.toString() ?? '';
          savedImage = data['profile_image']?.toString() ?? '';

          originalName = nameController.text;
          originalEmail = emailController.text;
        });
      } else {
        showMessage(result['message'] ?? 'Profile loading failed');
      }
    } catch (e) {
      debugPrint('PROFILE LOAD ERROR: $e');
      showMessage('Server connection failed');
    }

    if (mounted) {
      setState(() => isLoading = false);
    }
  }

  // UPDATE PROFILE
  Future<void> saveProfile() async {
    if (nameController.text.trim().isEmpty ||
        emailController.text.trim().isEmpty) {
      showMessage('Name and email are required');
      return;
    }

    setState(() => isSaving = true);

    try {
      final response = await http.post(
        Uri.parse('${baseUrl}update_admin_profile.php'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'admin_id': adminId,
          'admin_name': nameController.text.trim(),
          'email': emailController.text.trim(),
        }),
      );

      final result = jsonDecode(response.body);

      if (response.statusCode == 200 && result['success'] == true) {
        originalName = nameController.text.trim();
        originalEmail = emailController.text.trim();

        setState(() => isEditing = false);
        showMessage('Profile updated successfully');
      } else {
        showMessage(result['message'] ?? 'Update failed');
      }
    } catch (e) {
      debugPrint('PROFILE UPDATE ERROR: $e');
      showMessage('Something went wrong');
    }

    if (mounted) {
      setState(() => isSaving = false);
    }
  }

  // CANCEL EDIT
  void cancelEdit() {
    nameController.text = originalName;
    emailController.text = originalEmail;
    setState(() => isEditing = false);
  }

  // SELECT PHOTO
  Future<void> pickProfilePhoto() async {
    try {
      final XFile? photo = await picker.pickImage(
        source: ImageSource.gallery,
        imageQuality: 85,
        maxWidth: 1000,
      );

      if (photo == null) return;

      setState(() => selectedImage = File(photo.path));

      await uploadProfilePhoto();
    } catch (e) {
      debugPrint('PICK PHOTO ERROR: $e');
      showMessage('Unable to select photo');
    }
  }

  // UPLOAD PHOTO
  Future<void> uploadProfilePhoto() async {
    if (selectedImage == null) return;

    setState(() => isUploadingImage = true);

    try {
      final request = http.MultipartRequest(
        'POST',
        Uri.parse('${baseUrl}upload_admin_profile_image.php'),
      );

      request.fields['admin_id'] = adminId.toString();

      request.files.add(
        await http.MultipartFile.fromPath('profile_image', selectedImage!.path),
      );

      final streamedResponse = await request.send();
      final response = await http.Response.fromStream(streamedResponse);

      debugPrint('PHOTO UPLOAD RESPONSE: ${response.body}');

      final result = jsonDecode(response.body);

      if (response.statusCode == 200 && result['success'] == true) {
        final newImage = result['image']?.toString() ?? '';

        if (mounted) {
          setState(() {
            savedImage = newImage;
            selectedImage = null;
          });
        }

        showMessage('Profile photo updated successfully');
      } else {
        showMessage(result['message'] ?? 'Photo upload failed');
      }
    } catch (e) {
      debugPrint('PHOTO UPLOAD ERROR: $e');
      showMessage('Photo upload failed');
    } finally {
      if (mounted) {
        setState(() => isUploadingImage = false);
      }
    }
  }

  // RESET PASSWORD
  void resetPassword() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const PasswordSecurityPage()),
    );
  }

  // LOGOUT
  Future<void> logout() async {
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
              await prefs.remove('admin_name');
              await prefs.remove('admin_email');

              if (!mounted) return;

              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (_) => const SelectRoleScreen()),
                (route) => false,
              );
            },
            child: const Text('Logout', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  // MESSAGE
  void showMessage(String message) {
    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), behavior: SnackBarBehavior.floating),
    );
  }

  // NAVIGATION
  void openPage(Widget page) {
    Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => page));
  }

  // HEADER
  Widget header() {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
      child: Row(
        children: [
          Builder(
            builder: (ctx) => GestureDetector(
              onTap: () => Scaffold.of(ctx).openDrawer(),
              child: const Icon(Icons.menu, color: navy, size: 22),
            ),
          ),
          const SizedBox(width: 8),
          ClipRRect(
            borderRadius: BorderRadius.circular(5),
            child: Image.asset(
              'assets/images/logo.png',
              width: 30,
              height: 30,
              fit: BoxFit.contain,
              errorBuilder: (_, __, ___) =>
                  const Icon(Icons.spa, color: green, size: 22),
            ),
          ),
          const SizedBox(width: 7),
          const Text(
            'CuteKaya',
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w600,
              color: navy,
            ),
          ),
          const Spacer(),
          IconButton(
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints(minWidth: 30, minHeight: 30),
            onPressed: () => openPage(const NotificationPage()),
            icon: const Icon(Icons.notifications_none, color: navy, size: 20),
          ),
          const SizedBox(width: 5),
          IconButton(
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints(minWidth: 30, minHeight: 30),
            onPressed: () => setState(() => showSearch = !showSearch),
            icon: Icon(
              showSearch ? Icons.close : Icons.search,
              color: navy,
              size: 20,
            ),
          ),
        ],
      ),
    );
  }

  // SEARCH
  Widget searchBar() {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.fromLTRB(12, 0, 12, 10),
      child: TextField(
        controller: searchController,
        decoration: InputDecoration(
          hintText: 'Search profile...',
          isDense: true,
          prefixIcon: const Icon(Icons.search, size: 18),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
        ),
      ),
    );
  }

  // DRAWER ITEM
  Widget drawerItem(
    IconData icon,
    String title,
    Widget page, {
    bool selected = false,
  }) {
    return ListTile(
      dense: false,
      visualDensity: const VisualDensity(vertical: -1),
      leading: Icon(icon, color: selected ? green : grey, size: 22),
      title: Text(
        title,
        style: TextStyle(
          fontSize: 14,
          color: selected ? green : navy,
          fontWeight: selected ? FontWeight.bold : FontWeight.w500,
        ),
      ),
      trailing: selected
          ? Container(
              width: 6,
              height: 6,
              decoration: const BoxDecoration(
                color: green,
                shape: BoxShape.circle,
              ),
            )
          : null,
      onTap: () {
        Navigator.pop(context);
        if (!selected) openPage(page);
      },
    );
  }

  // DRAWER
  Widget buildDrawer() {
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
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    'Admin Panel',
                    style: TextStyle(color: Colors.white70, fontSize: 11),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 10),
            drawerItem(
              Icons.dashboard_outlined,
              'Dashboard',
              const DashboardPage(),
            ),
            drawerItem(
              Icons.inventory_2_outlined,
              'Products',
              const CatalogPage(),
            ),
            drawerItem(
              Icons.shopping_bag_outlined,
              'Orders',
              const ManageOrdersPage(),
            ),
            drawerItem(
              Icons.people_outline,
              'Customers',
              const ManageCustomerPage(),
            ),
            drawerItem(
              Icons.notifications_none,
              'Notifications',
              const NotificationPage(),
            ),
            drawerItem(
              Icons.local_offer_outlined,
              'Coupons',
              const MarketingCouponsPage(),
            ),
            drawerItem(
              Icons.star_outline_rounded,
              'Reviews',
              const CustomerReviewsPage(),
            ),
            drawerItem(
              Icons.person_outline,
              'Profile',
              const ProfilePage(),
              selected: true,
            ),
            const Spacer(),
            const Divider(height: 1),
            ListTile(
              leading: const Icon(Icons.logout, color: Colors.red),
              title: const Text(
                'Logout',
                style: TextStyle(color: Colors.red, fontSize: 14),
              ),
              onTap: logout,
            ),
            const SizedBox(height: 8),
          ],
        ),
      ),
    );
  }

  // PROFILE IMAGE
  Widget profilePhoto() {
    final imageUrl = savedImage.isNotEmpty
        ? Uri.parse(baseUrl).resolve(savedImage).toString()
        : '';

    return Stack(
      children: [
        Container(
          width: 72,
          height: 72,
          decoration: BoxDecoration(
            color: const Color(0xFFE8EEE9),
            border: Border.all(color: green),
            borderRadius: BorderRadius.circular(10),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(9),
            child: selectedImage != null
                ? Image.file(
                    selectedImage!,
                    width: 72,
                    height: 72,
                    fit: BoxFit.cover,
                  )
                : savedImage.isNotEmpty
                ? Image.network(
                    imageUrl,
                    key: ValueKey(imageUrl),
                    width: 72,
                    height: 72,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) =>
                        const Icon(Icons.person, color: green, size: 50),
                  )
                : const Icon(Icons.person, color: green, size: 50),
          ),
        ),
        Positioned(
          right: 0,
          bottom: 0,
          child: GestureDetector(
            onTap: isUploadingImage ? null : pickProfilePhoto,
            child: Container(
              width: 22,
              height: 22,
              decoration: BoxDecoration(
                color: navy,
                borderRadius: BorderRadius.circular(5),
              ),
              child: isUploadingImage
                  ? const Padding(
                      padding: EdgeInsets.all(4),
                      child: CircularProgressIndicator(
                        color: Colors.white,
                        strokeWidth: 2,
                      ),
                    )
                  : const Icon(Icons.edit, color: Colors.white, size: 11),
            ),
          ),
        ),
      ],
    );
  }

  // PROFILE INPUT
  Widget profileField(
    String label,
    TextEditingController controller,
    IconData icon,
  ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(
              fontSize: 8,
              color: grey,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 3),
          SizedBox(
            height: 32,
            child: TextField(
              controller: controller,
              readOnly: !isEditing,
              style: const TextStyle(fontSize: 10, color: navy),
              decoration: InputDecoration(
                prefixIcon: Icon(icon, color: green, size: 13),
                prefixIconConstraints: const BoxConstraints(minWidth: 26),
                suffixIcon: Icon(
                  isEditing ? Icons.edit : Icons.lock_outline,
                  size: 11,
                  color: grey,
                ),
                suffixIconConstraints: const BoxConstraints(minWidth: 24),
                filled: true,
                fillColor: isEditing ? Colors.white : const Color(0xFFF6F7F8),
                contentPadding: const EdgeInsets.symmetric(horizontal: 6),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(5),
                  borderSide: const BorderSide(color: Color(0xFFE5E8EC)),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(5),
                  borderSide: const BorderSide(color: Color(0xFFE5E8EC)),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(5),
                  borderSide: const BorderSide(color: green),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // STATIC FIELD
  Widget staticField(String label, String value, IconData icon) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(
              fontSize: 8,
              color: grey,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 3),
          Container(
            height: 32,
            padding: const EdgeInsets.symmetric(horizontal: 6),
            decoration: BoxDecoration(
              color: const Color(0xFFF6F7F8),
              border: Border.all(color: const Color(0xFFE5E8EC)),
              borderRadius: BorderRadius.circular(5),
            ),
            child: Row(
              children: [
                Icon(icon, color: green, size: 13),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    value,
                    style: const TextStyle(fontSize: 10, color: navy),
                  ),
                ),
                const Icon(Icons.lock_outline, size: 11, color: grey),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // PROFILE BODY
  Widget profileBody() {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(12, 5, 12, 8),
      child: Column(
        children: [
          profilePhoto(),
          const SizedBox(height: 5),
          Text(
            nameController.text.isEmpty ? 'Admin' : nameController.text,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.bold,
              color: navy,
            ),
          ),
          const SizedBox(height: 2),
          const Text(
            'SENIOR OPERATIONS LEAD',
            style: TextStyle(fontSize: 7, color: grey, letterSpacing: 0.8),
          ),
          const SizedBox(height: 9),

          Row(
            children: const [
              Icon(Icons.person_outline, color: green, size: 12),
              SizedBox(width: 4),
              Text(
                'PERSONAL SPACE',
                style: TextStyle(
                  fontSize: 8,
                  fontWeight: FontWeight.bold,
                  color: navy,
                ),
              ),
            ],
          ),

          const SizedBox(height: 5),

          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border.all(color: const Color(0xFFE4E8EC)),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Column(
              children: [
                Row(
                  children: [
                    const Expanded(
                      child: Text(
                        'Profile Details',
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                          color: navy,
                        ),
                      ),
                    ),
                    GestureDetector(
                      onTap: () {
                        if (isEditing) {
                          cancelEdit();
                        } else {
                          setState(() => isEditing = true);
                        }
                      },
                      child: Icon(
                        isEditing ? Icons.close : Icons.edit_outlined,
                        size: 13,
                        color: green,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 5),
                profileField(
                  'Display Name',
                  nameController,
                  Icons.person_outline,
                ),
                profileField(
                  'Work Email',
                  emailController,
                  Icons.email_outlined,
                ),
                staticField(
                  'Employee ID',
                  'Admin - $adminId',
                  Icons.badge_outlined,
                ),
                staticField(
                  'Department',
                  'Administration',
                  Icons.business_outlined,
                ),
                staticField(
                  'Administrative Role',
                  'Senior Operations Lead',
                  Icons.admin_panel_settings_outlined,
                ),
                if (isEditing)
                  SizedBox(
                    width: double.infinity,
                    height: 32,
                    child: ElevatedButton(
                      onPressed: isSaving ? null : saveProfile,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: navy,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(5),
                        ),
                      ),
                      child: isSaving
                          ? const SizedBox(
                              width: 15,
                              height: 15,
                              child: CircularProgressIndicator(
                                color: Colors.white,
                                strokeWidth: 2,
                              ),
                            )
                          : const Text(
                              'SAVE PROFILE',
                              style: TextStyle(
                                fontSize: 9,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                    ),
                  ),
              ],
            ),
          ),

          const SizedBox(height: 7),

          SizedBox(
            width: double.infinity,
            height: 32,
            child: ElevatedButton.icon(
              onPressed: resetPassword,
              icon: const Icon(Icons.lock_reset, size: 12),
              label: const Text(
                'RESET PASSWORD',
                style: TextStyle(fontSize: 8, fontWeight: FontWeight.bold),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: navy,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(5),
                ),
              ),
            ),
          ),

          const SizedBox(height: 6),

          SizedBox(
            width: double.infinity,
            height: 32,
            child: OutlinedButton.icon(
              onPressed: logout,
              icon: const Icon(Icons.logout, size: 12),
              label: const Text(
                'LOGOUT SESSION',
                style: TextStyle(fontSize: 8, fontWeight: FontWeight.bold),
              ),
              style: OutlinedButton.styleFrom(
                foregroundColor: Colors.red,
                side: const BorderSide(color: Colors.redAccent),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(5),
                ),
              ),
            ),
          ),

          const SizedBox(height: 4),

          const Text(
            'Version 1.0.0 | CuteKaya Admin',
            style: TextStyle(color: grey, fontSize: 7),
          ),
        ],
      ),
    );
  }

  // BOTTOM NAVIGATION
  Widget bottomNavigation() {
    return BottomNavigationBar(
      type: BottomNavigationBarType.fixed,
      currentIndex: 4,
      backgroundColor: Colors.white,
      selectedItemColor: green,
      unselectedItemColor: grey,
      selectedFontSize: 8,
      unselectedFontSize: 8,
      iconSize: 17,
      onTap: (index) {
        switch (index) {
          case 0:
            openPage(const DashboardPage());
            break;
          case 1:
            openPage(const CatalogPage());
            break;
          case 2:
            openPage(const ManageOrdersPage());
            break;
          case 3:
            openPage(const ManageCustomerPage());
            break;
          case 4:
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

  // BUILD
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bg,
      drawer: buildDrawer(),
      body: SafeArea(
        child: Column(
          children: [
            header(),
            if (showSearch) searchBar(),
            Expanded(
              child: isLoading
                  ? const Center(child: CircularProgressIndicator(color: green))
                  : profileBody(),
            ),
          ],
        ),
      ),
      bottomNavigationBar: bottomNavigation(),
    );
  }
}
