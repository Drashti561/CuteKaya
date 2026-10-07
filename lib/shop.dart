import 'package:flutter/material.dart';
import 'package:cutekaya/custom_scaffold.dart';

class ShopScreen extends StatefulWidget {
  const ShopScreen({super.key});

  @override
  State<ShopScreen> createState() => _ShopScreenState();
}

class _ShopScreenState extends State<ShopScreen> {
  final List<Map<String, dynamic>> _products = [
    {
      'title': 'Hyaluronic Serum',
      'subtitle': 'Hydrating Hyaluronic Acid',
      'price': '₹220.00',
      'image': 'assets/images/Hydra_Serum.png',
      'tag': 'NEW',
    },
    {
      'title': 'Vitamin C Serum',
      'subtitle': 'Brightening & Antioxidant',
      'price': '₹250.00',
      'image': 'assets/images/Vitamin_C.png',
      'tag': 'BEST SELLER',
    },
    {
      'title': 'Anti Dandruff Shampoo',
      'subtitle': 'Gentle Botanical Wash',
      'price': '₹380.00',
      'image': 'assets/images/Anti_Dandruff.png',
      'tag': 'VEGAN',
    },
    {
      'title': 'Ubtan Facewash',
      'subtitle': 'Turmeric & Saffron Cleanser',
      'price': '₹180.00',
      'image': 'assets/images/Ubtan_Facewash.png',
      'tag': null,
    },
    {
      'title': 'Keratin Hair Mask',
      'subtitle': 'Deep Conditioning Treatment',
      'price': '₹340.00',
      'image': 'assets/images/Hair_Mask.png',
      'tag': null,
    },
    {
      'title': 'Niacinamide Serum',
      'subtitle': 'Caffeine & Vitamin C',
      'price': '₹200.00',
      'image': 'assets/images/Niacinamide.png',
      'tag': null,
    },
    {
      'title': 'Argan Hair Serum',
      'subtitle': 'Goodness of Argan Oil',
      'price': '₹200.00',
      'image': 'assets/images/hair_serum.png',
      'tag': null,
    },
    {
      'title': 'Keratin Shampoo',
      'subtitle': 'Strengthening & Smoothing',
      'price': '₹200.00',
      'image': 'assets/images/Keratin_Shampoo.png',
      'tag': null,
    },
    {
      'title': 'Skin Brightening Cream',
      'subtitle': 'Natural Glow & Radiance',
      'price': '₹200.00',
      'image': 'assets/images/Whitening_Cream.png',
      'tag': null,
    },
    {
      'title': 'Sun Protection Lotion',
      'subtitle': 'SPF 50+ Broad Spectrum',
      'price': '₹200.00',
      'image': 'assets/images/Sun_Cream.png',
      'tag': null,
    },
    {
      'title': 'Creamy Glow Facewash',
      'subtitle': 'Gentle Cleansing & Hydration',
      'price': '₹330.00',
      'image': 'assets/images/ Glow_Facewash.png',
      'tag': null,
    },
    {
      'title': 'Anti-Acne Facewash',
      'subtitle': 'Tea Tree & Salicylic Acid',
      'price': '₹200.00',
      'image': 'assets/images/Anti_Acne.png',
      'tag': null,
    },
    {
      'title': 'Onion Hair Oil',
      'subtitle': 'Nourishing & Strengthening',
      'price': '₹500.00',
      'image': 'assets/images/Onion_Oil.png',
      'tag': null,
    },
    {
      'title': 'Spa Concept Shampoo',
      'subtitle': 'Relaxing & Revitalizing',
      'price': '₹500.00',
      'image': 'assets/images/Spa_Concept.png',
      'tag': null,
    },
    {
      'title': 'Harbal Facewash',
      'subtitle': 'Soothing & Refreshing',
      'price': '₹400.00',
      'image': 'assets/images/Herbal_Facewash.png',
      'tag': null,
    },
    {
      'title': 'Body Lotion',
      'subtitle': 'Moisturizing & Nourishing',
      'price': '₹400.00',
      'image': 'assets/images/lotion.png',
      'tag': null,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      currentIndex: 1, // SHOP ટેબ સક્રિય રહેશે
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 20),

              // =========================================================
              // 1. TITLE
              // =========================================================
              const Text(
                'Discover Botanical Purity',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontFamily: 'Georgia',
                  fontSize: 26,
                  fontWeight: FontWeight.w400,
                  color: Color(0xFF1E222E),
                ),
              ),

              const SizedBox(height: 18),

              // =========================================================
              // 2. SEARCH BAR
              // =========================================================
              Container(
                height: 42,
                decoration: BoxDecoration(
                  border: Border.all(
                    color: const Color(0xFFDFE2E8),
                    width: 0.9,
                  ),
                  borderRadius: BorderRadius.circular(2),
                  color: Colors.white,
                ),
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: Row(
                  children: [
                    Expanded(
                      child: TextField(
                        decoration: InputDecoration(
                          hintText: 'Search ingredients, concerns, products...',
                          hintStyle: TextStyle(
                            fontSize: 12,
                            color: Colors.grey.shade400,
                          ),
                          border: InputBorder.none,
                          isDense: true,
                          contentPadding: EdgeInsets.zero,
                        ),
                      ),
                    ),
                    Icon(Icons.search, size: 19, color: Colors.grey.shade500),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              // =========================================================
              // 3. 2-COLUMN PRODUCT GRID
              // =========================================================
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: _products.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 14,
                  mainAxisSpacing: 22,
                  childAspectRatio:
                      0.58, // કાર્ડની સાઈઝ સ્ક્રીન મુજબ પરફેક્ટ રાખવા
                ),
                itemBuilder: (context, index) {
                  final item = _products[index];
                  return _buildShopProductCard(
                    title: item['title']!,
                    subtitle: item['subtitle']!,
                    price: item['price']!,
                    imagePath: item['image']!,
                    tag: item['tag'],
                  );
                },
              ),

              const SizedBox(height: 28),
            ],
          ),
        ),
      ),
    );
  }

  // =========================================================
  // HELPER: PRODUCT CARD
  // =========================================================
  Widget _buildShopProductCard({
    required String title,
    required String subtitle,
    required String price,
    required String imagePath,
    String? tag,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Product Image with Tag
        Stack(
          children: [
            AspectRatio(
              aspectRatio: 1.0,
              child: Container(
                decoration: BoxDecoration(
                  color: const Color(0xFFF7F8FA),
                  borderRadius: BorderRadius.circular(2),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(2),
                  child: Image.asset(
                    imagePath,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) => Center(
                      child: Icon(
                        Icons.image_not_supported_outlined,
                        color: Colors.grey.shade400,
                        size: 30,
                      ),
                    ),
                  ),
                ),
              ),
            ),
            if (tag != null)
              Positioned(
                top: 8,
                left: 8,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 6,
                    vertical: 3,
                  ),
                  color: Colors.white,
                  child: Text(
                    tag,
                    style: const TextStyle(
                      color: Color(0xFF1E222E),
                      fontSize: 8.5,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 0.6,
                    ),
                  ),
                ),
              ),
          ],
        ),

        const SizedBox(height: 8),

        // Title
        Text(
          title,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(
            fontFamily: 'Georgia',
            fontSize: 13.5,
            fontWeight: FontWeight.w500,
            color: Color(0xFF1E222E),
          ),
        ),

        const SizedBox(height: 2),

        // Subtitle
        Text(
          subtitle,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(fontSize: 9.5, color: Color(0xFF8C8A96)),
        ),

        const SizedBox(height: 4),

        // Price
        Text(
          price,
          style: const TextStyle(
            fontSize: 12.5,
            fontWeight: FontWeight.bold,
            color: Color(0xFF1E222E),
          ),
        ),
      ],
    );
  }
}
