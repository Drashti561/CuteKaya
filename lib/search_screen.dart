import 'package:flutter/material.dart';
import 'package:cutekaya/category_products_screen.dart';
import 'package:cutekaya/product.dart';
import 'package:cutekaya/product_description.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _searchController = TextEditingController();

  final List<String> _recentSearches = [
    "Botanical Glow Serum",
    "Flocare Hair Mask",
    "Keratin Shampoo",
    "Body Lotion",
  ];

  // ✅ All products — search mate
  final List<Map<String, String>> _allProducts = [
    {
      'title': 'Creamy Glow Face Wash',
      'category': 'Skin Care',
      'subtitle': 'HIGH INTENSITY CONCENTRATE',
      'image': 'assets/images/Glow_Facewash.png',
      'price': '₹350.00',
    },
    {
      'title': 'Flocare Hair Mask',
      'category': 'Hair Care',
      'subtitle': 'DEEP RESTORATION',
      'image': 'assets/images/Hair_Mask.png',
      'price': '₹420.00',
    },
    {
      'title': 'Keratin Shampoo',
      'category': 'Hair Care',
      'subtitle': 'SMOOTH & SHINE',
      'image': 'assets/images/Keratin_Shampoo.png',
      'price': '₹280.00',
    },
    {
      'title': 'Body Lotion',
      'category': 'Bath & Body',
      'subtitle': 'MARINE MINERAL BALANCE',
      'image': 'assets/images/lotion.png',
      'price': '₹360.00',
    },
    {
      'title': 'Skin Rejuvenating Face Wash',
      'category': 'Skin Care',
      'subtitle': 'GLYCOLIC & SALICYLIC',
      'image': 'assets/images/Skin_Rejuvenating.png',
      'price': '₹290.00',
    },
    {
      'title': 'Anti-Dandruff Shampoo',
      'category': 'Hair Care',
      'subtitle': 'DRY & ITCHY SCALP',
      'image': 'assets/images/Anti_Dandruff.png',
      'price': '₹280.00',
    },
    {
      'title': 'Neem Soap',
      'category': 'Bath & Body',
      'subtitle': 'AYURVEDIC CARE',
      'image': 'assets/images/Neem_Soap.png',
      'price': '₹180.00',
    },
    {
      'title': 'Ubtan Face Wash',
      'category': 'Skin Care',
      'subtitle': 'AYURVEDIC BLEND',
      'image': 'assets/images/Ubtan_Facewash.png',
      'price': '₹250.00',
    },
  ];

  // ✅ Filtered results
  List<Map<String, String>> _filteredProducts = [];
  bool _isSearching = false;

  @override
  void initState() {
    super.initState();
    _searchController.addListener(_onSearchChanged);
  }

  @override
  void dispose() {
    _searchController.removeListener(_onSearchChanged);
    _searchController.dispose();
    super.dispose();
  }

  void _onSearchChanged() {
    final query = _searchController.text.trim().toLowerCase();

    setState(() {
      _isSearching = query.isNotEmpty;

      if (query.isEmpty) {
        _filteredProducts = [];
      } else {
        _filteredProducts = _allProducts.where((p) {
          final title = p['title']!.toLowerCase();
          final category = p['category']!.toLowerCase();
          return title.contains(query) || category.contains(query);
        }).toList();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Color(0xFF1B233D)),
          onPressed: () => Navigator.pop(context),
        ),
        title: Container(
          height: 42,
          decoration: BoxDecoration(
            color: const Color(0xFFF3F5F7),
            borderRadius: BorderRadius.circular(8),
          ),
          child: TextField(
            controller: _searchController,
            autofocus: true,
            decoration: const InputDecoration(
              hintText: "Search for products...",
              hintStyle: TextStyle(color: Colors.grey, fontSize: 14),
              prefixIcon: Icon(Icons.search, color: Colors.grey, size: 20),
              border: InputBorder.none,
              contentPadding: EdgeInsets.symmetric(vertical: 10),
            ),
          ),
        ),
      ),
      body: _isSearching
          ? _buildSearchResults()
          : SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "RECENT SEARCHES",
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        letterSpacing: 1.2,
                        color: Colors.grey,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Wrap(
                      spacing: 10,
                      runSpacing: 10,
                      children: _recentSearches.map((term) {
                        return GestureDetector(
                          onTap: () {
                            _searchController.text = term;
                            _searchController.selection =
                                TextSelection.fromPosition(
                                  TextPosition(offset: term.length),
                                );
                          },
                          child: Chip(
                            label: Text(
                              term,
                              style: const TextStyle(fontSize: 12),
                            ),
                            backgroundColor: Colors.white,
                            side: const BorderSide(color: Color(0xFFE5E7EB)),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(20),
                            ),
                            deleteIcon: const Icon(
                              Icons.close,
                              size: 14,
                              color: Colors.grey,
                            ),
                            onDeleted: () {
                              setState(() {
                                _recentSearches.remove(term);
                              });
                            },
                          ),
                        );
                      }).toList(),
                    ),
                    const SizedBox(height: 40),
                    const Text(
                      "POPULAR CATEGORIES",
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        letterSpacing: 1.2,
                        color: Colors.grey,
                      ),
                    ),
                    const SizedBox(height: 16),
                    _buildCategoryItem("Hair Care", Icons.spa_outlined),
                    _buildCategoryItem("Skin Care", Icons.water_drop_outlined),
                    _buildCategoryItem("Bath & Body", Icons.soap_outlined),
                  ],
                ),
              ),
            ),
    );
  }

  // ==========================================
  // ✅ Search Results
  // ==========================================
  Widget _buildSearchResults() {
    if (_filteredProducts.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(40.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.search_off, size: 64, color: Colors.grey.shade300),
              const SizedBox(height: 16),
              Text(
                'No results for "${_searchController.text}"',
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w500,
                  color: Color(0xFF1B233D),
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Try searching for something else',
                style: TextStyle(fontSize: 13, color: Colors.grey),
              ),
            ],
          ),
        ),
      );
    }

    return ListView.separated(
      padding: const EdgeInsets.all(20),
      itemCount: _filteredProducts.length,
      separatorBuilder: (context, index) =>
          const Divider(height: 1, color: Color(0xFFF0F0F2)),
      itemBuilder: (context, index) {
        final p = _filteredProducts[index];
        return ListTile(
          contentPadding: const EdgeInsets.symmetric(vertical: 8),
          leading: Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              color: const Color(0xFFF3F5F7),
              borderRadius: BorderRadius.circular(8),
            ),
            clipBehavior: Clip.antiAlias,
            child: Image.asset(
              p['image']!,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) =>
                  const Icon(Icons.image_outlined, color: Colors.grey),
            ),
          ),
          title: Text(
            p['title']!,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: Color(0xFF1B233D),
            ),
          ),
          subtitle: Text(
            p['category']!,
            style: const TextStyle(fontSize: 12, color: Colors.grey),
          ),
          trailing: Text(
            p['price']!,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: Color(0xFF1B233D),
            ),
          ),
          onTap: () {
            final product = Product(
              image: p['image']!,
              title: p['title']!,
              subtitle: p['subtitle'] ?? p['category']!,
              price: p['price']!,
              description:
                  'Experience the finest botanical formula crafted to nourish and transform your skin naturally.',
              tag: null,
            );

            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) =>
                    ProductDescriptionScreen(product: product),
              ),
            );
          },
        );
      },
    );
  }

  // ==========================================
  // ✅ Category Item — click → products page
  // ==========================================
  Widget _buildCategoryItem(String title, IconData icon) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: const Color(0xFFF3F5F7),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(icon, color: const Color(0xFF1B233D), size: 20),
      ),
      title: Text(
        title,
        style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w500),
      ),
      trailing: const Icon(
        Icons.arrow_forward_ios,
        size: 14,
        color: Colors.grey,
      ),
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => CategoryProductsScreen(categoryName: title),
          ),
        );
      },
    );
  }
}
