import 'package:flutter/material.dart';

class ProductDetailScreen extends StatefulWidget {
  // Pass product data here
  final String title;
  final String price;
  final String volume;
  final String description;
  final String imageUrl;

  const ProductDetailScreen({
    super.key,
    this.title = "Botanical Glow Serum",
    this.price = "₹350.00",
    this.volume = "50ml | 1.7 fl oz.",
    this.description = "Your signature high-intensity concentrate, infused with cold-pressed botanical oils and bakuchiol for the ultimate glow and youthful appearance.",
    this.imageUrl = "https://images.unsplash.com/photo-1620916566398-39f1143ab7be?auto=format&fit=crop&q=80&w=800",
  });

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {
  // Tab state
  int _selectedTabIndex = 0;

  // Custom Colors
  final Color _darkNavy = const Color(0xFF131D31);
  final Color _textGrey = const Color(0xFF6B7280);
  final Color _borderColor = const Color(0xFFE5E7EB);
  final Color _bgLight = const Color(0xFFF8F9FA);

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // --- Product Image ---
          Image.network(
            widget.imageUrl,
            width: double.infinity,
            height: 400,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) => Container(
              height: 400,
              color: _bgLight,
              child: const Center(child: Icon(Icons.image_not_supported, size: 50, color: Colors.grey)),
            ),
          ),
          
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // --- Category & Reviews ---
                Row(
                  children: [
                    Text(
                      "SHOP GLOW",
                      style: TextStyle(fontSize: 11, letterSpacing: 1.2, color: _textGrey, fontWeight: FontWeight.w600),
                    ),
                    const SizedBox(width: 8),
                    Container(width: 3, height: 3, decoration: BoxDecoration(color: _textGrey, shape: BoxShape.circle)),
                    const SizedBox(width: 8),
                    Text(
                      "4.9 (185 REVIEWS)",
                      style: TextStyle(fontSize: 11, letterSpacing: 1.2, color: _textGrey, fontWeight: FontWeight.w600),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                
                // --- Brand ---
                Text(
                  "BY CUTEKAYA SKINCARE",
                  style: TextStyle(fontSize: 11, letterSpacing: 1.2, color: _textGrey, fontWeight: FontWeight.w500),
                ),
                const SizedBox(height: 12),

                // --- Product Title ---
                Text(
                  widget.title,
                  style: TextStyle(
                    fontSize: 32,
                    fontFamily: 'Serif',
                    fontWeight: FontWeight.w400,
                    color: _darkNavy,
                    height: 1.1,
                  ),
                ),
                const SizedBox(height: 16),

                // --- Description ---
                Text(
                  widget.description,
                  style: TextStyle(fontSize: 15, height: 1.6, color: _textGrey),
                ),
                const SizedBox(height: 20),

                // --- Price & Volume ---
                Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      widget.price,
                      style: TextStyle(
                        fontSize: 20,
                        fontFamily: 'Serif',
                        fontWeight: FontWeight.w600,
                        color: _darkNavy,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Text(
                      widget.volume,
                      style: TextStyle(fontSize: 14, color: _textGrey),
                    ),
                  ],
                ),
                const SizedBox(height: 30),
                Divider(color: _borderColor),
                const SizedBox(height: 10),

                // --- Tabs (Overview, Ingredients, How to use) ---
                _buildTabs(),
                const SizedBox(height: 20),

                // --- Tab Content ---
                _buildTabContent(),
                const SizedBox(height: 30),

                // --- Feature Badges (Vegan, Cruelty Free, Paraben Free) ---
                _buildFeatureBadges(),
                const SizedBox(height: 30),

                // --- Product Highlights ---
                _buildProductHighlights(),
                const SizedBox(height: 40),

                // --- Complete the Ritual (Related Products) ---
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      "Complete the Ritual",
                      style: TextStyle(
                        fontSize: 24,
                        fontFamily: 'Serif',
                        fontWeight: FontWeight.w400,
                        color: _darkNavy,
                      ),
                    ),
                    Text(
                      "VIEW ALL",
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        letterSpacing: 1.0,
                        color: _darkNavy,
                        decoration: TextDecoration.underline,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                
                // Horizontal Scroll List
                SizedBox(
                  height: 280,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    children: [
                      _buildRelatedProductCard(
                        title: "Cloud Day Cream",
                        category: "MOISTURIZER",
                        price: "₹350.00",
                        image: "https://images.unsplash.com/photo-1608248543803-ba4f8c70ae0b?auto=format&fit=crop&q=80&w=300",
                      ),
                      const SizedBox(width: 16),
                      _buildRelatedProductCard(
                        title: "Gentle Wash Foam",
                        category: "CLEANSER",
                        price: "₹350.00",
                        image: "https://images.unsplash.com/photo-1556228578-0d85b1a4d571?auto=format&fit=crop&q=80&w=300",
                      ),
                      const SizedBox(width: 16),
                    ],
                  ),
                ),
                const SizedBox(height: 40),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ==========================================
  // Helper Widgets
  // ==========================================

  Widget _buildTabs() {
    return Row(
      children: [
        _buildTabItem("Overview", 0),
        const SizedBox(width: 24),
        _buildTabItem("Ingredients", 1),
        const SizedBox(width: 24),
        _buildTabItem("How to use", 2),
      ],
    );
  }

  Widget _buildTabItem(String title, int index) {
    bool isSelected = _selectedTabIndex == index;
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedTabIndex = index;
        });
      },
      child: Column(
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: 15,
              fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
              color: isSelected ? _darkNavy : _textGrey,
            ),
          ),
          const SizedBox(height: 8),
          Container(
            height: 2,
            width: 60, // Fixed underline width
            color: isSelected ? _darkNavy : Colors.transparent,
          ),
        ],
      ),
    );
  }

  Widget _buildTabContent() {
    // You can replace these texts with actual data per tab
    String content;
    switch (_selectedTabIndex) {
      case 0:
        content = "Designed for those who seek the pinnacle of botanical fitness, the Botanical Glow Serum is a high-performance multitasker that hydrates and revitalizes skin. Using a proprietary blend of sustainable sourced Kakadu Plum and Avocado Oil, it penetrates deep into the dermal layers to build elasticity and radiate.";
        break;
      case 1:
        content = "Kakadu Plum Extract, Avocado Oil, Bakuchiol, Hyaluronic Acid, Vitamin E, Jojoba Oil.";
        break;
      case 2:
        content = "Apply 3-4 drops to cleansed skin morning and night. Gently press into face and neck until fully absorbed. Follow with moisturizer.";
        break;
      default:
        content = "";
    }
    
    return Text(
      content,
      style: TextStyle(fontSize: 15, height: 1.6, color: _textGrey),
    );
  }

  Widget _buildFeatureBadges() {
    return Wrap(
      spacing: 12,
      runSpacing: 12,
      children: [
        _buildBadgeItem(Icons.change_history, "100% VEGAN"),
        _buildBadgeItem(Icons.favorite, "CRUELTY FREE"),
        _buildBadgeItem(Icons.details, "PARABEN FREE"),
      ],
    );
  }

  Widget _buildBadgeItem(IconData icon, String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: _bgLight,
        borderRadius: BorderRadius.circular(4),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: _darkNavy),
          const SizedBox(width: 8),
          Text(
            label,
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.8,
              color: _darkNavy,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProductHighlights() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: const Color(0xFFF4F6FC), // Light lavender
        borderRadius: BorderRadius.circular(4),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "PRODUCT HIGHLIGHTS",
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              letterSpacing: 1.2,
              color: _darkNavy,
            ),
          ),
          const SizedBox(height: 16),
          _buildHighlightItem("Morning & Night Use"),
          _buildHighlightItem("Dermatologist Tested"),
          _buildHighlightItem("Sustainable glass packaging"),
        ],
      ),
    );
  }

  Widget _buildHighlightItem(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Row(
        children: [
          Icon(Icons.check, size: 18, color: _darkNavy),
          const SizedBox(width: 12),
          Text(
            text,
            style: TextStyle(fontSize: 15, color: _darkNavy),
          ),
        ],
      ),
    );
  }

  Widget _buildRelatedProductCard({
    required String title,
    required String category,
    required String price,
    required String image,
  }) {
    return SizedBox(
      width: 180,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 180,
            width: double.infinity,
            decoration: BoxDecoration(
              color: _bgLight,
              borderRadius: BorderRadius.circular(4),
              image: DecorationImage(
                image: NetworkImage(image),
                fit: BoxFit.cover,
              ),
            ),
          ),
          const SizedBox(height: 12),
          Text(
            category,
            style: TextStyle(fontSize: 10, letterSpacing: 1.0, color: _textGrey),
          ),
          const SizedBox(height: 4),
          Text(
            title,
            style: TextStyle(
              fontSize: 15,
              fontFamily: 'Serif',
              fontWeight: FontWeight.w400,
              color: _darkNavy,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            price,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: _darkNavy,
            ),
          ),
        ],
      ),
    );
  }
}