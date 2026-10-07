import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';
import 'dart:typed_data';
import 'catalog.dart';
import 'dashboard.dart';
import 'notification.dart';
import 'manage_orders.dart';
import 'manage_customer.dart';
import 'profile.dart';

class AddProductPage extends StatefulWidget {
  const AddProductPage({super.key});

  @override
  State<AddProductPage> createState() => _AddProductPageState();
}

class _AddProductPageState extends State<AddProductPage> {
  final List<String> _tags = ['ORGANIC', 'HANDMADE'];
  final TextEditingController _tagController = TextEditingController();
  final TextEditingController _nameCtrl = TextEditingController();
  final TextEditingController _descCtrl = TextEditingController();
  final TextEditingController _priceCtrl = TextEditingController();
  final TextEditingController _discountCtrl = TextEditingController();
  String _selectedCategory = '';

  Uint8List? _mainImage;
  Uint8List? _image2;
  Uint8List? _image3;

  bool _showSearchBar = false;
  final TextEditingController _searchCtrl = TextEditingController();

  @override
  void dispose() {
    _tagController.dispose();
    _nameCtrl.dispose();
    _descCtrl.dispose();
    _priceCtrl.dispose();
    _discountCtrl.dispose();
    _searchCtrl.dispose();
    super.dispose();
  }

  void _addTag(String value) {
    final trimmed = value.trim().toUpperCase();
    if (trimmed.isNotEmpty && !_tags.contains(trimmed)) {
      setState(() => _tags.add(trimmed));
    }
    _tagController.clear();
  }

  void _removeTag(String tag) {
    setState(() => _tags.remove(tag));
  }

  Future<void> _pickImage(int index) async {
    try {
      FilePickerResult? result = await FilePicker.platform.pickFiles(
        type: FileType.image,
        withData: true,
      );
      if (result == null || result.files.isEmpty) return;
      final bytes = result.files.first.bytes;
      if (bytes == null) return;
      setState(() {
        if (index == 0) {
          _mainImage = bytes;
        } else if (index == 1) {
          _image2 = bytes;
        } else if (index == 2) {
          _image3 = bytes;
        }
      });
    } catch (e) {
      _showError('Failed to pick image: $e');
    }
  }

  void _removeImage(int index) {
    setState(() {
      if (index == 0) {
        _mainImage = null;
      } else if (index == 1) {
        _image2 = null;
      } else if (index == 2) {
        _image3 = null;
      }
    });
  }

  void _saveProduct() {
    if (_nameCtrl.text.trim().isEmpty) {
      _showError('⚠️ Please enter Product Name');
      return;
    }
    if (_priceCtrl.text.trim().isEmpty) {
      _showError('⚠️ Please enter Product Price');
      return;
    }
    if (_selectedCategory.isEmpty) {
      _showError('⚠️ Please select a Category');
      return;
    }
    if (_mainImage == null) {
      _showError('⚠️ Please add Main Image');
      return;
    }

    globalProducts.add({
      'imageBytes': _mainImage,
      'imagePath': 'assets/CuteKaya_Logo.jpeg',
      'title': _nameCtrl.text.trim(),
      'status': 'IN STOCK',
      'statusColor': const Color(0xFF4CAF50),
      'sku': 'SKU: NEW-${DateTime.now().millisecondsSinceEpoch % 10000}',
      'price': '₹${_priceCtrl.text.trim()}',
      'inventoryLabel': 'INVENTORY',
      'inventoryValue': '100 units',
      'inventoryColor': const Color(0xFF0A1F33),
      'isLowStock': false,
      'category': _selectedCategory.toUpperCase(),
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('✅ "${_nameCtrl.text.trim()}" added!'),
        backgroundColor: const Color(0xFF4CAF50),
        duration: const Duration(seconds: 2),
      ),
    );

    Navigator.pop(context);
  }

  void _showError(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(msg),
        backgroundColor: const Color(0xFFE53935),
        duration: const Duration(seconds: 2),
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
                    const Text('Add Product',
                        style: TextStyle(
                            fontSize: 26,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF0A1F33))),
                    const SizedBox(height: 6),
                    const Text('Fill in the details to add a new product.',
                        style: TextStyle(
                            fontSize: 13, color: Color(0xFF7A8A9A))),
                    const SizedBox(height: 24),
                    _buildLabel('PRODUCT MEDIA *'),
                    const SizedBox(height: 10),
                    _buildMediaRow(),
                    const SizedBox(height: 24),
                    _buildCard(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text('Basic Information',
                              style: TextStyle(
                                  fontSize: 17,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFF0A1F33))),
                          const SizedBox(height: 20),
                          _buildLabel('PRODUCT NAME *',
                              insideCard: true),
                          const SizedBox(height: 8),
                          _buildTextField(
                            controller: _nameCtrl,
                            hint: 'e.g. Organic Eucalyptus Soy Candle',
                          ),
                          const SizedBox(height: 18),
                          _buildLabel('DESCRIPTION', insideCard: true),
                          const SizedBox(height: 8),
                          _buildTextField(
                            controller: _descCtrl,
                            hint:
                                'Describe the botanical essence and craftsmanship...',
                            maxLines: 4,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 14),
                    Row(
                      children: [
                        Expanded(
                          child: _buildCard(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                _buildLabel('PRICING *',
                                    insideCard: true),
                                const SizedBox(height: 8),
                                _buildIconTextField(
                                    controller: _priceCtrl,
                                    hint: '0.00',
                                    prefix: '₹'),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: _buildCard(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                _buildLabel('DISCOUNT %',
                                    insideCard: true),
                                const SizedBox(height: 8),
                                _buildIconTextField(
                                    controller: _discountCtrl,
                                    hint: '0',
                                    suffix: Icons.percent),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 14),
                    _buildCard(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text('Categorization',
                              style: TextStyle(
                                  fontSize: 17,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFF0A1F33))),
                          const SizedBox(height: 20),
                          _buildLabel('COLLECTION / CATEGORY *',
                              insideCard: true),
                          const SizedBox(height: 8),
                          _buildDropdown(),
                          const SizedBox(height: 18),
                          _buildLabel('SEARCH TAGS', insideCard: true),
                          const SizedBox(height: 10),
                          _buildTagsWrap(),
                          const SizedBox(height: 10),
                          _buildTagInput(),
                        ],
                      ),
                    ),
                    const SizedBox(height: 24),
                    SizedBox(
                      width: double.infinity,
                      height: 52,
                      child: ElevatedButton.icon(
                        onPressed: _saveProduct,
                        icon: const Icon(Icons.save_outlined,
                            color: Colors.white, size: 18),
                        label: const Text(
                          'SAVE PRODUCT',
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
                    const SizedBox(height: 14),
                    const Center(
                      child: Text(
                        'Changes will be visible across all sales channels instantly.',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                            fontSize: 10.5, color: Color(0xFF9EADBC)),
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

  // ✅ DRAWER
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
                        borderRadius: BorderRadius.circular(10)),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: Image.asset('assets/CuteKaya_Logo.jpeg',
                          fit: BoxFit.cover,
                          errorBuilder: (c, e, s) => const Icon(Icons.spa,
                              color: Color(0xFF0A1F33), size: 26)),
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
            _drawerItem(Icons.inventory_2_outlined, 'Products', true, () {
              Navigator.pop(context);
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

  Widget _buildSearchBar() {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
      child: Container(
        decoration: BoxDecoration(
            color: const Color(0xFFF5F7FA),
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: const Color(0xFFE8ECF0))),
        child: TextField(
          controller: _searchCtrl,
          autofocus: true,
          decoration: const InputDecoration(
            hintText: 'Search...',
            hintStyle: TextStyle(color: Color(0xFF9EADBC), fontSize: 13),
            prefixIcon: Icon(Icons.search,
                color: Color(0xFF7A8A9A), size: 20),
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
          const Text('Add Product',
              style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF0A1F33))),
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

  Widget _buildMediaRow() {
    return Row(
      children: [
        Expanded(
          flex: 2,
          child: _buildMediaBox(
              index: 0,
              imageBytes: _mainImage,
              label: 'MAIN IMAGE',
              isMain: true),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: _buildMediaBox(
              index: 1, imageBytes: _image2, label: ''),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: _buildMediaBox(
              index: 2, imageBytes: _image3, label: ''),
        ),
      ],
    );
  }

  Widget _buildMediaBox({
    required int index,
    required Uint8List? imageBytes,
    required String label,
    bool isMain = false,
  }) {
    final hasImage = imageBytes != null;
    return GestureDetector(
      onTap: () => _pickImage(index),
      child: Container(
        height: 100,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color:
                hasImage ? const Color(0xFF4CAF50) : const Color(0xFFD8DEE5),
            width: hasImage ? 2 : 1.2,
          ),
        ),
        child: Stack(
          children: [
            Center(
              child: hasImage
                  ? ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: Image.memory(imageBytes,
                          fit: BoxFit.cover,
                          width: double.infinity,
                          height: double.infinity),
                    )
                  : Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          isMain ? Icons.photo_camera_outlined : Icons.add,
                          color: isMain
                              ? const Color(0xFF0A1F33)
                              : const Color(0xFFB0BEC5),
                          size: isMain ? 28 : 22,
                        ),
                        if (isMain) ...[
                          const SizedBox(height: 6),
                          Text(label,
                              style: const TextStyle(
                                  fontSize: 9,
                                  fontWeight: FontWeight.w600,
                                  letterSpacing: 0.8,
                                  color: Color(0xFF0A1F33))),
                        ],
                      ],
                    ),
            ),
            if (hasImage)
              Positioned(
                top: 4,
                right: 4,
                child: GestureDetector(
                  onTap: () => _removeImage(index),
                  child: Container(
                    height: 22,
                    width: 22,
                    decoration: BoxDecoration(
                        color: const Color(0xFFE53935),
                        shape: BoxShape.circle,
                        border:
                            Border.all(color: Colors.white, width: 1.5)),
                    child: const Icon(Icons.close,
                        color: Colors.white, size: 12),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildCard({required Widget child}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: const Color(0xFFEEEEEE))),
      child: child,
    );
  }

  Widget _buildLabel(String text, {bool insideCard = false}) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: insideCard ? 0 : 4),
      child: Text(text,
          style: const TextStyle(
              fontSize: 10.5,
              fontWeight: FontWeight.w600,
              color: Color(0xFF7A8A9A),
              letterSpacing: 1.0)),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String hint,
    int maxLines = 1,
  }) {
    return TextField(
      controller: controller,
      maxLines: maxLines,
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: const TextStyle(
            color: Color(0xFF9EADBC), fontSize: 13),
        contentPadding:
            const EdgeInsets.symmetric(vertical: 16, horizontal: 14),
        filled: true,
        fillColor: const Color(0xFFF8FAFC),
        enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: const BorderSide(color: Color(0xFFE0E4E8))),
        focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: const BorderSide(color: Color(0xFF0A1F33))),
      ),
    );
  }

  Widget _buildIconTextField({
    required TextEditingController controller,
    required String hint,
    String? prefix,
    IconData? suffix,
  }) {
    return TextField(
      controller: controller,
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: const TextStyle(
            color: Color(0xFF9EADBC), fontSize: 13),
        prefixText: prefix,
        prefixStyle: const TextStyle(
            color: Color(0xFF0A1F33),
            fontSize: 14,
            fontWeight: FontWeight.w600),
        suffixIcon: suffix != null
            ? Icon(suffix, color: const Color(0xFF7A8A9A), size: 18)
            : null,
        contentPadding:
            const EdgeInsets.symmetric(vertical: 16, horizontal: 14),
        filled: true,
        fillColor: const Color(0xFFF8FAFC),
        enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: const BorderSide(color: Color(0xFFE0E4E8))),
        focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: const BorderSide(color: Color(0xFF0A1F33))),
      ),
    );
  }

  Widget _buildDropdown() {
    final categories = [
      'Indoor',
      'Succulents',
      'Flowering',
      'Outdoor',
      'Skincare'
    ];
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14),
      decoration: BoxDecoration(
          color: const Color(0xFFF8FAFC),
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: const Color(0xFFE0E4E8))),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: _selectedCategory.isEmpty ? null : _selectedCategory,
          hint: const Text('Select a category',
              style: TextStyle(
                  color: Color(0xFF9EADBC), fontSize: 13)),
          isExpanded: true,
          icon: const Icon(Icons.keyboard_arrow_down,
              color: Color(0xFF7A8A9A)),
          items: categories.map((c) {
            return DropdownMenuItem<String>(
              value: c,
              child: Text(c,
                  style: const TextStyle(
                      fontSize: 13, color: Color(0xFF0A1F33))),
            );
          }).toList(),
          onChanged: (value) {
            setState(() => _selectedCategory = value ?? '');
          },
        ),
      ),
    );
  }

  Widget _buildTagsWrap() {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: _tags.map((tag) {
        return Container(
          padding:
              const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
          decoration: BoxDecoration(
              color: const Color(0xFFEAF3EC),
              borderRadius: BorderRadius.circular(20)),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(tag,
                  style: const TextStyle(
                      fontSize: 10.5,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF0A1F33),
                      letterSpacing: 0.5)),
              const SizedBox(width: 6),
              GestureDetector(
                onTap: () => _removeTag(tag),
                child: const Icon(Icons.close,
                    size: 14, color: Color(0xFF0A1F33)),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }

  Widget _buildTagInput() {
    return TextField(
      controller: _tagController,
      onSubmitted: _addTag,
      decoration: InputDecoration(
        hintText: 'Add tags...',
        hintStyle: const TextStyle(
            color: Color(0xFF9EADBC), fontSize: 13),
        contentPadding:
            const EdgeInsets.symmetric(vertical: 16, horizontal: 14),
        filled: true,
        fillColor: const Color(0xFFF8FAFC),
        enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: const BorderSide(color: Color(0xFFE0E4E8))),
        focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: const BorderSide(color: Color(0xFF0A1F33))),
      ),
    );
  }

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
            active: true,
            onTap: () => Navigator.pop(context),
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
                    borderRadius: BorderRadius.circular(8)),
                child: Icon(icon, color: Colors.white, size: 18),
              )
            else
              SizedBox(
                height: 32,
                width: 32,
                child: Icon(icon,
                    color: const Color(0xFF7A8A9A), size: 22),
              ),
            const SizedBox(height: 4),
            Text(label,
                style: TextStyle(
                    fontSize: 11,
                    fontWeight:
                        active ? FontWeight.bold : FontWeight.w500,
                    color: active
                        ? const Color(0xFF4A7C59)
                        : const Color(0xFF7A8A9A))),
            if (active) ...[
              const SizedBox(height: 3),
              Container(
                height: 4,
                width: 4,
                decoration: const BoxDecoration(
                    color: Color(0xFF4A7C59), shape: BoxShape.circle),
              ),
            ],
          ],
        ),
      ),
    );
  }
}