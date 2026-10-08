import 'package:flutter/material.dart';
import 'package:cutekaya/custom_scaffold.dart';
import 'product.dart';
import 'product_description.dart';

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
      'description':
          'This lightweight serum is formulated with hyaluronic acid to deeply hydrate and plump your skin, leaving it soft, smooth, and radiant.',
    },
    {
      'title': 'Vitamin C Serum',
      'subtitle': 'Brightening & Antioxidant',
      'price': '₹250.00',
      'image': 'assets/images/Vitamin_C.png',
      'tag': 'BEST SELLER',
      'description':
          'A powerful antioxidant serum that brightens dull skin, fades dark spots, and protects against environmental damage.',
    },
    {
      'title': 'Anti Dandruff Shampoo',
      'subtitle': 'Gentle Botanical Wash',
      'price': '₹380.00',
      'image': 'assets/images/Anti_Dandruff.png',
      'tag': 'VEGAN',
      'description':
          'A gentle botanical shampoo that helps eliminate dandruff while nourishing your scalp and leaving hair soft and healthy.',
    },
    {
      'title': 'Ubtan Facewash',
      'subtitle': 'Turmeric & Saffron Cleanser',
      'price': '₹180.00',
      'image': 'assets/images/Ubtan_Facewash.png',
      'tag': null,
      'description':
          'A traditional Ubtan facewash enriched with turmeric and saffron to cleanse, brighten, and refresh your skin naturally.',
    },
    {
      'title': 'Keratin Hair Mask',
      'subtitle': 'Deep Conditioning Treatment',
      'price': '₹340.00',
      'image': 'assets/images/Hair_Mask.png',
      'tag': null,
      'description':
          'An intense keratin hair mask that repairs damage, smooths frizz, and restores shine for healthier-looking hair.',
    },
    {
      'title': 'Niacinamide Serum',
      'subtitle': 'Caffeine & Vitamin C',
      'price': '₹200.00',
      'image': 'assets/images/Niacinamide.png',
      'tag': null,
      'description':
          'A niacinamide serum with caffeine and vitamin C that reduces dullness, controls oil, and evens out skin tone.',
    },
    {
      'title': 'Argan Hair Serum',
      'subtitle': 'Goodness of Argan Oil',
      'price': '₹200.00',
      'image': 'assets/images/hair_serum.png',
      'tag': null,
      'description':
          'A lightweight hair serum enriched with argan oil that nourishes, tames frizz, and adds a natural shine.',
    },
    {
      'title': 'Keratin Shampoo',
      'subtitle': 'Strengthening & Smoothing',
      'price': '₹200.00',
      'image': 'assets/images/Keratin_Shampoo.png',
      'tag': null,
      'description':
          'A strengthening keratin shampoo that smooths hair, reduces breakage, and leaves it soft and manageable.',
    },
    {
      'title': 'Skin Brightening Cream',
      'subtitle': 'Natural Glow & Radiance',
      'price': '₹200.00',
      'image': 'assets/images/Whitening_Cream.png',
      'tag': null,
      'description':
          'A brightening cream that fades dark spots and gives your skin a natural, healthy glow with regular use.',
    },
    {
      'title': 'Sun Protection Lotion',
      'subtitle': 'SPF 50+ Broad Spectrum',
      'price': '₹200.00',
      'image': 'assets/images/Sun_Cream.png',
      'tag': null,
      'description':
          'A broad-spectrum SPF 50+ sunscreen that protects your skin from harmful UVA and UVB rays without feeling greasy.',
    },
    {
      'title': 'Creamy Glow Facewash',
      'subtitle': 'Gentle Cleansing & Hydration',
      'price': '₹330.00',
      'image': 'assets/images/Glow_Facewash.png',
      'tag': null,
      'description':
          'A creamy facewash that gently cleanses while hydrating, leaving your skin fresh and glowing.',
    },
    {
      'title': 'Anti-Acne Facewash',
      'subtitle': 'Tea Tree & Salicylic Acid',
      'price': '₹200.00',
      'image': 'assets/images/Anti_Acne.png',
      'tag': null,
      'description':
          'An anti-acne facewash with tea tree and salicylic acid that fights pimples and keeps your skin clear.',
    },
    {
      'title': 'Onion Hair Oil',
      'subtitle': 'Nourishing & Strengthening',
      'price': '₹500.00',
      'image': 'assets/images/Onion_Oil.png',
      'tag': null,
      'description':
          'An onion hair oil that nourishes the scalp, strengthens roots, and promotes healthy hair growth.',
    },
    {
      'title': 'Spa Concept Shampoo',
      'subtitle': 'Relaxing & Revitalizing',
      'price': '₹500.00',
      'image': 'assets/images/Spa_Concept.png',
      'tag': null,
      'description':
          'A spa-inspired shampoo that relaxes and revitalizes your hair with a luxurious, calming fragrance.',
    },
    {
      'title': 'Herbal Facewash',
      'subtitle': 'Soothing & Refreshing',
      'price': '₹400.00',
      'image': 'assets/images/Herbal_Facewash.png',
      'tag': null,
      'description':
          'A herbal facewash that soothes and refreshes your skin with natural botanical extracts.',
    },
    {
      'title': 'Body Lotion',
      'subtitle': 'Moisturizing & Nourishing',
      'price': '₹400.00',
      'image': 'assets/images/lotion.png',
      'tag': null,
      'description':
          'A deeply moisturizing body lotion that nourishes dry skin and keeps it soft and supple all day.',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      currentIndex: 1,
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 20),

              // ================= TITLE =================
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

              // ================= SEARCH BAR =================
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

              // ================= PRODUCT GRID =================
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: _products.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 14,
                  mainAxisSpacing: 22,
                  childAspectRatio: 0.58,
                ),
                itemBuilder: (context, index) {
                  final item = _products[index];

                  // Map → Product
                  final product = Product(
                    title: item['title']!,
                    subtitle: item['subtitle']!,
                    price: item['price']!,
                    image: item['image']!,
                    tag: item['tag'],
                    description:
                        item['description'] ?? 'No description available.',
                  );

                  return GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              ProductDescriptionScreen(product: product),
                        ),
                      );
                    },
                    child: _buildShopProductCard(
                      title: item['title']!,
                      subtitle: item['subtitle']!,
                      price: item['price']!,
                      imagePath: item['image']!,
                      tag: item['tag'],
                    ),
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
        Text(
          subtitle,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(fontSize: 9.5, color: Color(0xFF8C8A96)),
        ),
        const SizedBox(height: 4),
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
