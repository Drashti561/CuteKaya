import 'package:flutter/material.dart';
import 'package:cutekaya/custom_scaffold.dart';
import 'package:cutekaya/shop.dart';
import 'package:cutekaya/collections_screen.dart';
import 'package:cutekaya/product.dart';
import 'package:cutekaya/product_description.dart';
import 'package:cutekaya/category_products_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return CustomScaffold(
      currentIndex: 0,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // =========================================================
            // 1. HERO BANNER
            // =========================================================
            Stack(
              children: [
                SizedBox(
                  height: size.height * 0.52,
                  width: double.infinity,
                  child: Image.asset(
                    'assets/images/hero_banner.png',
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) => Container(
                      color: const Color(0xFF1B233D),
                      child: const Center(
                        child: Icon(
                          Icons.image_outlined,
                          color: Colors.white54,
                          size: 60,
                        ),
                      ),
                    ),
                  ),
                ),
                Positioned.fill(
                  child: Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.black.withOpacity(0.10),
                          Colors.black.withOpacity(0.35),
                        ],
                      ),
                    ),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 24,
                      vertical: 20,
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text(
                          'THE BOTANICAL\nSERIES',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontFamily: 'Georgia',
                            fontSize: 26,
                            fontWeight: FontWeight.w600,
                            letterSpacing: 2.2,
                            color: Colors.white,
                            height: 1.25,
                          ),
                        ),
                        const SizedBox(height: 12),
                        const Text(
                          'PURE. NATURAL. TRANSFORMATIVE.',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 9,
                            fontWeight: FontWeight.w600,
                            letterSpacing: 1.8,
                            color: Colors.white70,
                          ),
                        ),
                        const SizedBox(height: 10),
                        const Text(
                          'Experience our purest collection, meticulously\ncrafted with botanical ingredients to support\nyour skin naturally.',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 11,
                            height: 1.45,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(height: 22),

                        ElevatedButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const CollectionsScreen(),
                              ),
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF131D31),
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 28,
                              vertical: 13,
                            ),
                            elevation: 0,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(4),
                            ),
                          ),
                          child: const Text(
                            'EXPLORE THE COLLECTION',
                            style: TextStyle(
                              fontSize: 10.5,
                              letterSpacing: 1.6,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 32),

            // =========================================================
            // 2. BROWSE CATEGORIES
            // =========================================================
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  const Text(
                    'Browse Categories',
                    style: TextStyle(
                      fontFamily: 'Georgia',
                      fontSize: 22,
                      fontStyle: FontStyle.italic,
                      fontWeight: FontWeight.w500,
                      color: Color(0xFF171A26),
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const ShopScreen(),
                        ),
                      );
                    },
                    child: const Text(
                      'VIEW ALL',
                      style: TextStyle(
                        fontSize: 9.5,
                        letterSpacing: 1.4,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF5F5D6B),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            SizedBox(
              height: 215,
              child: ListView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                children: [
                  _buildSplitCategoryCard(
                    context: context,
                    title: 'Hair Care',
                    count: '6',
                    leftImage: 'assets/images/hair_serum.png',
                  ),
                  _buildSplitCategoryCard(
                    context: context,
                    title: 'Skin Care',
                    count: '8',
                    leftImage: 'assets/images/Ubtan_Facewash.png',
                  ),
                  _buildSplitCategoryCard(
                    context: context,
                    title: 'Bath & Body',
                    count: '4',
                    leftImage: 'assets/images/Neem_Soap.png',
                  ),
                ],
              ),
            ),

            const SizedBox(height: 40),

            // =========================================================
            // 3. JUST ARRIVED
            // =========================================================
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 20),
              height: 170,
              decoration: BoxDecoration(
                color: const Color(0xFFF8F9FD),
                borderRadius: BorderRadius.circular(4),
              ),
              child: Row(
                children: [
                  Expanded(
                    flex: 4,
                    child: Padding(
                      padding: const EdgeInsets.all(12),
                      child: Image.asset(
                        'assets/images/Skin_Rejuvenating.png',
                        fit: BoxFit.contain,
                        errorBuilder: (context, error, stackTrace) =>
                            const Icon(Icons.broken_image, color: Colors.grey),
                      ),
                    ),
                  ),
                  Expanded(
                    flex: 6,
                    child: Padding(
                      padding: const EdgeInsets.all(10),
                      child: Image.asset(
                        'assets/images/Night_Cream.png',
                        fit: BoxFit.contain,
                        errorBuilder: (context, error, stackTrace) =>
                            const Icon(Icons.broken_image, color: Colors.grey),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 26),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const Text(
                    'JUST ARRIVED',
                    style: TextStyle(
                      fontSize: 9,
                      letterSpacing: 2.2,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF8B8997),
                    ),
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    "Nature's Finest Flow",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontFamily: 'Georgia',
                      fontSize: 22,
                      fontStyle: FontStyle.italic,
                      fontWeight: FontWeight.w500,
                      color: Color(0xFF151824),
                    ),
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'Our latest additions blend ethical sourcing with modern biotechnology. A sophisticated formula that ensures skin stays hydrated for 24 hours. A masterpiece of botanical engineering.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 11,
                      height: 1.55,
                      color: Color(0xFF6C6A78),
                    ),
                  ),
                  const SizedBox(height: 16),
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.circle, size: 4, color: Color(0xFF1B233D)),
                      SizedBox(width: 8),
                      Text(
                        '100% VEGAN & CRUELTY FREE',
                        style: TextStyle(
                          fontSize: 9.5,
                          fontWeight: FontWeight.w600,
                          letterSpacing: 1.2,
                          color: Color(0xFF1B233D),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.circle, size: 4, color: Color(0xFF1B233D)),
                      SizedBox(width: 8),
                      Text(
                        'DERMATOLOGICALLY TESTED',
                        style: TextStyle(
                          fontSize: 9.5,
                          fontWeight: FontWeight.w600,
                          letterSpacing: 1.2,
                          color: Color(0xFF1B233D),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 18),

                  OutlinedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const CollectionsScreen(),
                        ),
                      );
                    },
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(
                        color: Color(0xFF181F34),
                        width: 1.1,
                      ),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 32,
                        vertical: 12,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                    child: const Text(
                      'VIEW MORE',
                      style: TextStyle(
                        fontSize: 10,
                        letterSpacing: 1.6,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF181F34),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 48),

            // =========================================================
            // 4. SHOP THE BEST
            // =========================================================
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                children: [
                  const Center(
                    child: Text(
                      'SHOP THE BEST',
                      style: TextStyle(
                        fontSize: 13,
                        letterSpacing: 2.2,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF151824),
                      ),
                    ),
                  ),
                  const SizedBox(height: 6),
                  const Center(
                    child: Text(
                      'Handpicked favorites from our community.',
                      style: TextStyle(
                        fontSize: 11.5,
                        color: Color(0xFF7A7886),
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),

                  GridView.count(
                    crossAxisCount: 2,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    crossAxisSpacing: 14,
                    mainAxisSpacing: 20,
                    childAspectRatio: 0.54,
                    children: [
                      _buildProductCard(
                        context: context,
                        title: 'Smooth & Shine Hair Serum',
                        category: 'HAIR OIL & SERUMS',
                        price: '₹220.00',
                        imagePath: 'assets/images/hair_serum.png',
                        hasSale: true,
                      ),
                      _buildProductCard(
                        context: context,
                        title: 'Anti-Dandruff Scalp Shampoo',
                        category: 'DRY & ITCHY SCALP',
                        price: '₹280.00',
                        imagePath: 'assets/images/Anti_Dandruff.png',
                      ),
                      _buildProductCard(
                        context: context,
                        title: 'Whitening Body Lotion',
                        category: 'GRAPE SEED OIL',
                        price: '₹340.00',
                        imagePath: 'assets/images/Whitening_Cream.png',
                      ),
                      _buildProductCard(
                        context: context,
                        title: 'Skin Rejuvenating Face Wash',
                        category: 'GLYCOLIC & SALICYLIC',
                        price: '₹290.00',
                        imagePath: 'assets/images/Skin_Rejuvenating.png',
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  // =========================================================
  // CATEGORY CARD — click → category products page
  // =========================================================
  Widget _buildSplitCategoryCard({
    required BuildContext context,
    required String title,
    required String count,
    required String leftImage,
  }) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => CategoryProductsScreen(categoryName: title),
          ),
        );
      },
      behavior: HitTestBehavior.opaque,
      child: Container(
        width: 175,
        margin: const EdgeInsets.only(right: 14),
        decoration: BoxDecoration(
          color: const Color(0xFFF9F9FC),
          borderRadius: BorderRadius.circular(4),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: ClipRRect(
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(4),
                  topRight: Radius.circular(4),
                ),
                child: SizedBox(
                  width: double.infinity,
                  child: Image.asset(
                    leftImage,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) =>
                        Container(color: Colors.grey.shade200),
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontFamily: 'Georgia',
                      fontSize: 13.5,
                      fontStyle: FontStyle.italic,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF1B233D),
                    ),
                  ),
                  Text(
                    count,
                    style: const TextStyle(
                      fontSize: 11,
                      color: Color(0xFF8A8896),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // =========================================================
  // PRODUCT CARD
  // =========================================================
  Widget _buildProductCard({
    required BuildContext context,
    required String title,
    required String category,
    required String price,
    required String imagePath,
    bool hasSale = false,
  }) {
    return GestureDetector(
      onTap: () {
        final product = Product(
          image: imagePath,
          title: title,
          subtitle: category,
          price: price,
          description:
              'Experience the finest botanical formula crafted to nourish and transform your skin naturally.',
          tag: hasSale ? 'SALE' : null,
        );

        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ProductDescriptionScreen(product: product),
          ),
        );
      },
      behavior: HitTestBehavior.opaque,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              AspectRatio(
                aspectRatio: 1.0,
                child: Container(
                  decoration: BoxDecoration(
                    color: const Color(0xFFF7F8FC),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(4),
                    child: Padding(
                      padding: const EdgeInsets.all(8),
                      child: Image.asset(
                        imagePath,
                        fit: BoxFit.contain,
                        errorBuilder: (context, error, stackTrace) => Center(
                          child: Icon(
                            Icons.image_not_supported_outlined,
                            color: Colors.grey.shade400,
                            size: 32,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              if (hasSale)
                Positioned(
                  top: 8,
                  left: 8,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 6,
                      vertical: 3,
                    ),
                    color: const Color(0xFF151824),
                    child: const Text(
                      'SALE',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 8.5,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1.0,
                      ),
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            title,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: Color(0xFF161A28),
              height: 1.25,
            ),
          ),
          const SizedBox(height: 3),
          Text(
            category,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 8.5,
              letterSpacing: 0.8,
              color: Color(0xFF8B8997),
            ),
          ),
          const SizedBox(height: 4),
          Text(
            price,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.bold,
              color: Color(0xFF151824),
            ),
          ),
        ],
      ),
    );
  }
}
