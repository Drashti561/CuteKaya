import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:file_picker/file_picker.dart';

import 'dashboard.dart';
import 'catalog.dart';
import 'manage_orders.dart';
import 'manage_customer.dart';
import 'profile.dart';
import 'marketing_coupons.dart';
import 'customer_reviews.dart';

class NotificationPage extends StatefulWidget {
  const NotificationPage({super.key});

  @override
  State<NotificationPage> createState() => _NotificationPageState();
}

class _NotificationPageState extends State<NotificationPage> {
  static const String baseUrl = 'http://10.223.145.201/cashfree_api/';

  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _messageController = TextEditingController();

  final Color navy = const Color(0xFF0A1F33);
  final Color green = const Color(0xFF4A7C59);
  final Color background = const Color(0xFFF7F8FA);

  String _selectedAudience = "All Users";
  String _selectedDelivery = "Send Now";

  DateTime? _scheduledDate;
  File? _selectedImage;

  bool _isSending = false;
  int _currentIndex = 3;

  @override
  void dispose() {
    _titleController.dispose();
    _messageController.dispose();
    super.dispose();
  }

  // ================= SEND NOTIFICATION =================

  Future<void> sendNotification() async {
    final title = _titleController.text.trim();
    final message = _messageController.text.trim();

    if (title.isEmpty || message.isEmpty) {
      _showMessage('Please enter notification title and message.');
      return;
    }

    if (_selectedAudience != 'All Users') {
      _showMessage('Currently only All Users is supported by API.');
      return;
    }

    if (_selectedDelivery != 'Send Now') {
      _showMessage('Scheduled notifications are not configured yet.');
      return;
    }

    setState(() => _isSending = true);

    try {
      final response = await http.post(
        Uri.parse('${baseUrl}notification.php'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'title': title,
          'message': message,
          'audience': _selectedAudience,
          'delivery_type': _selectedDelivery,
          'scheduled_at': null,
        }),
      );

      final result = jsonDecode(response.body);

      if (response.statusCode == 200 && result['success'] == true) {
        final totalUsers = result['data']?['total_users'] ?? 0;

        _titleController.clear();
        _messageController.clear();

        if (!mounted) return;

        setState(() {
          _selectedAudience = 'All Users';
          _selectedDelivery = 'Send Now';
          _scheduledDate = null;
          _selectedImage = null;
        });

        _showMessage('Notification saved successfully for $totalUsers users.');
      } else {
        _showMessage(result['message'] ?? 'Failed to send notification.');
      }
    } catch (e) {
      _showMessage('Server connection failed. Please check PHP server.');
    } finally {
      if (mounted) {
        setState(() => _isSending = false);
      }
    }
  }

  // ================= IMAGE PICKER =================

  Future<void> _pickImage() async {
    try {
      final result = await FilePicker.platform.pickFiles(
        type: FileType.image,
        allowMultiple: false,
      );

      if (result == null || result.files.isEmpty) return;

      final file = result.files.first;

      if (file.size > 2 * 1024 * 1024) {
        _showMessage('Image size must be less than 2 MB.');
        return;
      }

      if (file.path != null) {
        setState(() => _selectedImage = File(file.path!));
      }
    } catch (e) {
      _showMessage('Unable to select image.');
    }
  }

  void _removeImage() {
    setState(() => _selectedImage = null);
  }

  // ================= DATE PICKER =================

  Future<void> _pickDate() async {
    final date = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );

    if (date != null && mounted) {
      setState(() => _scheduledDate = date);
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

  void _navigate(int index) {
    if (index == _currentIndex) return;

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
        page = const NotificationPage();
        break;
      case 4:
        page = const ManageCustomerPage();
        break;
      case 5:
        page = const ProfilePage();
        break;
      default:
        page = const DashboardPage();
    }

    Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => page));
  }

  void _openPage(Widget page) {
    Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => page));
  }

  // ================= HEADER =================

  PreferredSizeWidget _buildHeader() {
    return AppBar(
      backgroundColor: Colors.white,
      foregroundColor: navy,
      elevation: 0,
      toolbarHeight: 52,
      titleSpacing: 0,
      title: Row(
        children: [
          Image.asset(
            'assets/images/logo.png',
            height: 30,
            width: 30,
            errorBuilder: (_, __, ___) =>
                Icon(Icons.spa, color: green, size: 27),
          ),
          const SizedBox(width: 7),
          Text(
            'CuteKaya',
            style: TextStyle(
              color: navy,
              fontWeight: FontWeight.w600,
              fontSize: 17,
            ),
          ),
        ],
      ),
      actions: [
        IconButton(
          icon: const Icon(Icons.notifications_none, size: 21),
          onPressed: () {},
        ),
        IconButton(icon: const Icon(Icons.search, size: 21), onPressed: () {}),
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
              padding: const EdgeInsets.symmetric(vertical: 22),
              child: Column(
                children: [
                  Image.asset(
                    'assets/images/logo.png',
                    height: 60,
                    width: 60,
                    errorBuilder: (_, __, ___) =>
                        const Icon(Icons.spa, size: 48, color: Colors.white),
                  ),
                  const SizedBox(height: 8),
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
                    selected: true,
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
          fontWeight: selected ? FontWeight.bold : FontWeight.w500,
          fontSize: 14,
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

  // ================= TITLE =================

  Widget _pageTitle() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Notification',
          style: TextStyle(
            fontSize: 23,
            fontWeight: FontWeight.bold,
            color: navy,
          ),
        ),
        const SizedBox(height: 3),
        Text(
          'Send a push notification to your customers.',
          style: TextStyle(fontSize: 11.5, color: Colors.grey.shade600),
        ),
      ],
    );
  }

  // ================= SECTION LABEL =================

  Widget _label(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Text(
        text.toUpperCase(),
        style: TextStyle(
          color: Colors.grey.shade700,
          fontSize: 10,
          fontWeight: FontWeight.bold,
          letterSpacing: 0.5,
        ),
      ),
    );
  }

  // ================= INPUT FIELD =================

  Widget _inputField({
    required TextEditingController controller,
    required String hint,
    int maxLines = 1,
  }) {
    return TextField(
      controller: controller,
      maxLines: maxLines,
      style: TextStyle(color: navy, fontSize: 12),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: TextStyle(color: Colors.grey.shade500, fontSize: 11),
        filled: true,
        fillColor: Colors.white,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 10,
          vertical: 10,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(6),
          borderSide: BorderSide(color: Colors.grey.shade300),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(6),
          borderSide: BorderSide(color: Colors.grey.shade300),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(6),
          borderSide: BorderSide(color: green, width: 1.2),
        ),
      ),
    );
  }

  // ================= IMAGE UPLOAD BOX =================

  Widget _uploadBox() {
    return GestureDetector(
      onTap: _pickImage,
      child: Container(
        width: double.infinity,
        height: 110,
        decoration: BoxDecoration(
          color: const Color(0xFFF3F4F6),
          borderRadius: BorderRadius.circular(7),
          border: Border.all(color: Colors.grey.shade400, width: 1),
        ),
        child: _selectedImage == null
            ? Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.image_outlined,
                    color: Colors.grey.shade600,
                    size: 25,
                  ),
                  const SizedBox(height: 5),
                  Text(
                    'Tap to upload asset',
                    style: TextStyle(color: navy, fontSize: 11),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'JPG, PNG, WEBP • Max 2MB',
                    style: TextStyle(color: Colors.grey.shade600, fontSize: 9),
                  ),
                ],
              )
            : Stack(
                fit: StackFit.expand,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(7),
                    child: Image.file(_selectedImage!, fit: BoxFit.cover),
                  ),
                  Positioned(
                    right: 4,
                    top: 4,
                    child: IconButton(
                      onPressed: _removeImage,
                      icon: const Icon(Icons.close, size: 18),
                      style: IconButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: Colors.red,
                      ),
                    ),
                  ),
                ],
              ),
      ),
    );
  }

  // ================= AUDIENCE CHIP =================

  Widget _audienceChip(String title) {
    final selected = _selectedAudience == title;

    return GestureDetector(
      onTap: () => setState(() => _selectedAudience = title),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 6),
        decoration: BoxDecoration(
          color: selected ? const Color(0xFFD4F0CD) : Colors.white,
          borderRadius: BorderRadius.circular(6),
          border: Border.all(color: selected ? green : Colors.grey.shade300),
        ),
        child: Text(
          title,
          style: TextStyle(
            color: selected ? green : navy,
            fontSize: 10,
            fontWeight: selected ? FontWeight.w600 : FontWeight.normal,
          ),
        ),
      ),
    );
  }

  // ================= DELIVERY BUTTON =================

  Widget _deliveryButton(String title) {
    final selected = _selectedDelivery == title;

    return Expanded(
      child: GestureDetector(
        onTap: () {
          setState(() {
            _selectedDelivery = title;
            if (title == 'Send Now') _scheduledDate = null;
          });
        },
        child: Container(
          height: 37,
          decoration: BoxDecoration(
            color: selected ? const Color(0xFFD4F0CD) : Colors.white,
            borderRadius: BorderRadius.circular(6),
            border: Border.all(color: selected ? green : Colors.grey.shade300),
          ),
          alignment: Alignment.center,
          child: Text(
            title,
            style: TextStyle(
              color: selected ? green : navy,
              fontSize: 10,
              fontWeight: selected ? FontWeight.w600 : FontWeight.normal,
            ),
          ),
        ),
      ),
    );
  }

  // ================= DATE SELECTOR =================

  Widget _scheduleDateBox() {
    return GestureDetector(
      onTap: _pickDate,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 9),
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border.all(color: Colors.grey.shade300),
          borderRadius: BorderRadius.circular(6),
        ),
        child: Row(
          children: [
            Icon(Icons.calendar_month_outlined, color: green, size: 18),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                _scheduledDate == null
                    ? 'Select Schedule Date'
                    : '${_scheduledDate!.day.toString().padLeft(2, '0')}/'
                          '${_scheduledDate!.month.toString().padLeft(2, '0')}/'
                          '${_scheduledDate!.year}',
                style: TextStyle(color: navy, fontSize: 11),
              ),
            ),
            const Icon(Icons.keyboard_arrow_down, size: 18),
          ],
        ),
      ),
    );
  }

  // ================= SEND BUTTON =================

  Widget _sendButton() {
    return SizedBox(
      width: double.infinity,
      height: 42,
      child: ElevatedButton(
        onPressed: _isSending ? null : sendNotification,
        style: ElevatedButton.styleFrom(
          backgroundColor: navy,
          foregroundColor: Colors.white,
          elevation: 2,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        ),
        child: _isSending
            ? const SizedBox(
                height: 19,
                width: 19,
                child: CircularProgressIndicator(
                  color: Colors.white,
                  strokeWidth: 2,
                ),
              )
            : const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.send_outlined, size: 14),
                  SizedBox(width: 7),
                  Text(
                    'SEND NOTIFICATION',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      letterSpacing: 0.8,
                      fontSize: 10,
                    ),
                  ),
                ],
              ),
      ),
    );
  }

  // ================= MAIN BODY =================

  Widget _buildBody() {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(14, 10, 14, 15),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _pageTitle(),

          const SizedBox(height: 16),

          _label('Notification Title'),
          _inputField(
            controller: _titleController,
            hint: 'e.g. New Seasonal Collection!',
          ),

          const SizedBox(height: 12),

          _label('Message Body'),
          _inputField(
            controller: _messageController,
            hint: 'Craft a compelling message for your audience...',
            maxLines: 3,
          ),

          const SizedBox(height: 15),

          _label('Notification Image (Optional)'),
          _uploadBox(),

          const SizedBox(height: 15),

          _label('Target Audience'),
          Wrap(
            spacing: 5,
            runSpacing: 6,
            children: [
              _audienceChip('All Users'),
              _audienceChip('New Users'),
              _audienceChip('Premium Members'),
              _audienceChip('Inactive (30d+)'),
            ],
          ),

          const SizedBox(height: 15),

          _label('Delivery Schedule'),
          Row(
            children: [
              _deliveryButton('Send Now'),
              const SizedBox(width: 8),
              _deliveryButton('Schedule Date'),
            ],
          ),

          if (_selectedDelivery == 'Schedule Date') ...[
            const SizedBox(height: 8),
            _scheduleDateBox(),
            const SizedBox(height: 5),
            Text(
              'Scheduled notifications are not connected yet.',
              style: TextStyle(color: Colors.orange.shade800, fontSize: 10),
            ),
          ],

          const SizedBox(height: 18),

          _sendButton(),
          const SizedBox(height: 10),
        ],
      ),
    );
  }

  // ================= BUILD =================

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: background,
      drawer: _buildDrawer(),
      appBar: _buildHeader(),
      body: _buildBody(),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: green,
        unselectedItemColor: Colors.grey,
        backgroundColor: Colors.white,
        onTap: _navigate,
        selectedFontSize: 10,
        unselectedFontSize: 9,
        iconSize: 18,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.dashboard_outlined),
            label: 'Home',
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
            icon: Icon(Icons.notifications_outlined),
            label: 'Notifications',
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
