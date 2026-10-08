import 'package:flutter/material.dart';
import 'package:cutekaya/custom_scaffold.dart';
import 'package:cutekaya/product.dart';
import 'package:cutekaya/product_description.dart';

class WishlistScreen extends StatefulWidget {
  const WishlistScreen({super.key});

  @override
  State<WishlistScreen> createState() => _WishlistScreenState();
}

class _WishlistScreenState extends State<WishlistScreen> {
  @override
  Widget build(BuildContext context) {
    // ✅ ProductDescriptionScreen mathi wishlist items
    final List<Product> favoriteItems = ProductDescriptionScreen.wishlistItems;

    return CustomScaffold(
      currentIndex: 2,
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 18),

              // ============ HEADER ============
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

              // ============ EMPTY STATE ============
              if (favoriteItems.isEmpty)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 80),
                  child: Column(
                    children: [
                      Icon(
                        Icons.favorite_border,
                        size: 64,
                        color: Colors.grey.shade300,
                      ),
                      const SizedBox(height: 16),
                      const Text(
                        'Your wishlist is empty',
                        style: TextStyle(
                          fontFamily: 'Georgia',
                          fontSize: 18,
                          fontWeight: FontWeight.w500,
                          color: Color(0xFF151824),
                        ),
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        'Tap the heart icon on a product\nto save it here.',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 13,
                          color: Color(0xFF8B8997),
                          height: 1.5,
                        ),
                      ),
                    ],
                  ),
                )
              // ============ WISHLIST ITEMS ============
              else
                ListView.separated(
                  itemCount: favoriteItems.length,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  separatorBuilder: (context, index) =>
                      const SizedBox(height: 32),
                  itemBuilder: (context, index) {
                    final item = favoriteItems[index];

                    return _buildFavoriteCard(
                      context: context,
                      title: item.title,
                      subtitle: item.subtitle,
                      price: item.price,
                      imagePath: item.image,
                      hasTag: item.tag != null,
                      tagText: item.tag ?? '',
                      // ❌ Remove from wishlist
                      onRemove: () {
                        setState(() {
                          ProductDescriptionScreen.wishlistItems.removeAt(
                            index,
                          );
                        });
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              '${item.title} removed from wishlist',
                            ),
                            duration: const Duration(seconds: 1),
                          ),
                        );
                      },
                      // 🛍️ Add to Bag
                      onAddToBag: () {
                        if (!ProductDescriptionScreen.cartItems.any(
                          (p) => p.title == item.title,
                        )) {
                          ProductDescriptionScreen.cartItems.add(item);
                        }
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text('${item.title} added to bag'),
                            duration: const Duration(seconds: 1),
                          ),
                        );
                      },
                      // 👉 Click card → product page
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                ProductDescriptionScreen(product: item),
                          ),
                        );
                      },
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

  // ==========================================
  // Card Widget
  // ==========================================
  Widget _buildFavoriteCard({
    required BuildContext context,
    required String title,
    required String subtitle,
    required String price,
    required String imagePath,
    required VoidCallback onRemove,
    required VoidCallback onAddToBag,
    required VoidCallback onTap,
    bool hasTag = false,
    String tagText = '',
  }) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ============ IMAGE + OVERLAYS ============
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

              // ❌ Remove button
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

              // 🏷️ Tag
              if (hasTag && tagText.isNotEmpty)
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

          // ============ TITLE ============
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

          // ============ SUBTITLE ============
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

          // ============ PRICE + ADD TO BAG ============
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
      ),
    );
  }
}
