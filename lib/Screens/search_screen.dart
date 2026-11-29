import 'package:flutter/material.dart';
import 'package:cutekaya/Screens/category_products_screen.dart';
import 'package:cutekaya/product.dart';
import 'package:cutekaya/product_description.dart';
import 'package:cutekaya/services/product_api.dart';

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

  List<Product> _filteredProducts = [];

  bool _isSearching = false;
  bool _isLoading = false;
  String? _errorMessage;

  int _searchRequestId = 0;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _searchProducts(String value) async {
    final query = value.trim();
    final requestId = ++_searchRequestId;

    if (query.isEmpty) {
      setState(() {
        _isSearching = false;
        _isLoading = false;
        _filteredProducts = [];
        _errorMessage = null;
      });
      return;
    }

    setState(() {
      _isSearching = true;
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      final products = await ProductApi.getProducts(search: query);

      if (!mounted || requestId != _searchRequestId) return;

      setState(() {
        _filteredProducts = products;
        _isLoading = false;
      });
    } catch (e) {
      if (!mounted || requestId != _searchRequestId) return;

      setState(() {
        _filteredProducts = [];
        _isLoading = false;
        _errorMessage = 'Products load thai shakya nathi.';
      });
    }
  }

  void _selectRecentSearch(String term) {
    _searchController.text = term;
    _searchController.selection = TextSelection.fromPosition(
      TextPosition(offset: term.length),
    );
    _searchProducts(term);
  }

  void _saveRecentSearch(String term) {
    if (term.trim().isEmpty) return;

    setState(() {
      _recentSearches.remove(term);
      _recentSearches.insert(0, term);

      if (_recentSearches.length > 10) {
        _recentSearches.removeLast();
      }
    });
  }

  Widget _buildProductImage(String image) {
    if (image.startsWith('http://') || image.startsWith('https://')) {
      return Image.network(
        image,
        width: 56,
        height: 56,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) {
          return const Icon(Icons.image_outlined, color: Colors.grey);
        },
      );
    }

    return Image.asset(
      image,
      width: 56,
      height: 56,
      fit: BoxFit.cover,
      errorBuilder: (context, error, stackTrace) {
        return const Icon(Icons.image_outlined, color: Colors.grey);
      },
    );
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
            onChanged: _searchProducts,
            onSubmitted: (value) {
              _saveRecentSearch(value.trim());
            },
            decoration: InputDecoration(
              hintText: "Search for products...",
              hintStyle: const TextStyle(color: Colors.grey, fontSize: 14),
              prefixIcon: const Icon(
                Icons.search,
                color: Colors.grey,
                size: 20,
              ),
              suffixIcon: _searchController.text.isNotEmpty
                  ? IconButton(
                      icon: const Icon(
                        Icons.close,
                        size: 20,
                        color: Colors.grey,
                      ),
                      onPressed: () {
                        _searchController.clear();
                        _searchProducts('');
                      },
                    )
                  : null,
              border: InputBorder.none,
              contentPadding: const EdgeInsets.symmetric(vertical: 10),
            ),
          ),
        ),
      ),
      body: _isSearching ? _buildSearchResults() : _buildRecentSearches(),
    );
  }

  Widget _buildRecentSearches() {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(20),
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
                  onTap: () => _selectRecentSearch(term),
                  child: Chip(
                    label: Text(term, style: const TextStyle(fontSize: 12)),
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
    );
  }

  Widget _buildSearchResults() {
    if (_isLoading) {
      return const Center(
        child: CircularProgressIndicator(color: Color(0xFFC97878)),
      );
    }

    if (_errorMessage != null) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(_errorMessage!, style: const TextStyle(color: Colors.red)),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: () {
                _searchProducts(_searchController.text);
              },
              child: const Text('Retry'),
            ),
          ],
        ),
      );
    }

    if (_filteredProducts.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(40),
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
      separatorBuilder: (context, index) {
        return const Divider(height: 1, color: Color(0xFFF0F0F2));
      },
      itemBuilder: (context, index) {
        final product = _filteredProducts[index];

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
            child: _buildProductImage(product.image),
          ),
          title: Text(
            product.title,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: Color(0xFF1B233D),
            ),
          ),
          subtitle: Text(
            product.subtitle,
            style: const TextStyle(fontSize: 12, color: Colors.grey),
          ),
          trailing: Text(
            product.price,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: Color(0xFF1B233D),
            ),
          ),
          onTap: () {
            _saveRecentSearch(product.title);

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
