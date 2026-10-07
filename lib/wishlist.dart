import 'package:flutter/material.dart';
import 'package:cutekaya/custom_scaffold.dart';

class WishlistScreen extends StatelessWidget {
  const WishlistScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Sample items list
    final List<Map<String, dynamic>> favoriteItems = [
      {
        'title': 'Niacinamide Serum',
        'subtitle': 'VITAMIN C + BOTANICAL OIL',
        'price': '₹850.00',
        'image': 'assets/images/Niacinamide.png',
        'hasTag': false,
      },
      {
        'title': 'Midnight Jasmine Cream',
        'subtitle': 'NIGHT RECOVERY COMPLEX',
        'price': '₹380.00',
        'image': 'assets/images/Night_Cream.png',
        'hasTag': false,
      },
      {
        'title': 'Keratin Shampoo',
        'subtitle': 'PURIFYING PORE MIST',
        'price': '₹920.00',
        'image': 'assets/images/Keratin_Shampoo.png',
        'hasTag': true,
        'tagText': 'NEW',
      },
      {
        'title': 'Flocare Body Lotion',
        'subtitle': 'MARINE MINERAL BALANCE',
        'price': '₹360.00',
        'image': 'assets/images/Body_lotion.png',
        'hasTag': false,
      },
    ];

    return CustomScaffold(
      currentIndex: 2, // Wishlist tab active raheshe
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 18),

              // Header section
              const Text(
                'CURATED FOR YOU',
                style: TextStyle(
                  fontSize: 9,
                  letterSpacing: 2.0,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF8B8997),
                ),
              ),
              const SizedBox(height: 6),
              const Text(
                'Saved Favorites',
                style: TextStyle(
                  fontFamily: 'Georgia',
                  fontSize: 26,
                  fontWeight: FontWeight.w500,
                  color: Color(0xFF151824),
                ),
              ),
              const SizedBox(height: 8),
              Container(width: 32, height: 1.2, color: const Color(0xFFD4D4DC)),
              const SizedBox(height: 24),

              // Favorites List Cards
              ListView.separated(
                itemCount: favoriteItems.length,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                separatorBuilder: (context, index) =>
                    const SizedBox(height: 32),
                itemBuilder: (context, index) {
                  final item = favoriteItems[index];
                  return _buildFavoriteCard(
                    title: item['title']!,
                    subtitle: item['subtitle']!,
                    price: item['price']!,
                    imagePath: item['image']!,
                    hasTag: item['hasTag'] ?? false,
                    tagText: item['tagText'] ?? '',
                    onRemove: () {},
                    onAddToBag: () {},
                  );
                },
              ),

              const SizedBox(height: 32),
            ],
          ),
        ),
      ),
    );
  }

  // Card Widget
  Widget _buildFavoriteCard({
    required String title,
    required String subtitle,
    required String price,
    required String imagePath,
    required VoidCallback onRemove,
    required VoidCallback onAddToBag,
    bool hasTag = false,
    String tagText = '',
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Image box with cancel and optional tag
        Stack(
          children: [
            Container(
              height: 270,
              width: double.infinity,
              decoration: BoxDecoration(
                color: const Color(0xFFF7F8FC),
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
                      size: 38,
                    ),
                  ),
                ),
              ),
            ),

            // Top right Close/Remove button
            Positioned(
              top: 10,
              right: 10,
              child: GestureDetector(
                onTap: onRemove,
                child: Container(
                  width: 26,
                  height: 26,
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.9),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.close,
                    size: 15,
                    color: Color(0xFF1B233D),
                  ),
                ),
              ),
            ),

            // Optional Tag (e.g. NEW)
            if (hasTag)
              Positioned(
                bottom: 12,
                left: 12,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 3,
                  ),
                  color: const Color(0xFFEBD2A0),
                  child: Text(
                    tagText,
                    style: const TextStyle(
                      fontSize: 8.5,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1.0,
                      color: Color(0xFF151824),
                    ),
                  ),
                ),
              ),
          ],
        ),

        const SizedBox(height: 14),

        // Product Title
        Text(
          title,
          style: const TextStyle(
            fontFamily: 'Georgia',
            fontSize: 16,
            fontWeight: FontWeight.w500,
            color: Color(0xFF151824),
          ),
        ),

        const SizedBox(height: 3),

        // Product Subtitle
        Text(
          subtitle,
          style: const TextStyle(
            fontSize: 9,
            letterSpacing: 1.0,
            fontWeight: FontWeight.w600,
            color: Color(0xFF8B8997),
          ),
        ),

        const SizedBox(height: 12),

        // Price and Add to Bag Button Row
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              price,
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w700,
                color: Color(0xFF151824),
              ),
            ),
            ElevatedButton(
              onPressed: onAddToBag,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF131D31),
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(
                  horizontal: 22,
                  vertical: 10,
                ),
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              child: const Text(
                'Add to Bag',
                style: TextStyle(fontSize: 11, fontWeight: FontWeight.w500),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
