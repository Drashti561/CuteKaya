import 'package:flutter/material.dart';
import 'product.dart';
import 'custom_scaffold.dart';
import 'shipping_address_screen.dart';
import 'package:cutekaya/wishlist.dart';
import 'package:cutekaya/cart_screen.dart';

class ProductDescriptionScreen extends StatefulWidget {
  final Product product;

  const ProductDescriptionScreen({super.key, required this.product});

  // ✅ STATIC LISTS — PUBLIC CLASS MA (aa jaruri chhe)
  static final List<Product> wishlistItems = [];
  static final List<Product> cartItems = [];

  @override
  State<ProductDescriptionScreen> createState() =>
      _ProductDescriptionScreenState();
}

class _ProductDescriptionScreenState extends State<ProductDescriptionScreen> {
  int _selectedTab = 0;
  bool _isWishlisted = false;

  // ==========================================
  //  WISHLIST — add + navigate
  // ==========================================
  void _toggleWishlist() {
    // Wishlist ma add
    if (!ProductDescriptionScreen.wishlistItems.any(
      (p) => p.title == widget.product.title,
    )) {
      ProductDescriptionScreen.wishlistItems.add(widget.product);
    }

    setState(() {
      _isWishlisted = true;
    });

    // SnackBar
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${widget.product.title} added to wishlist'),
        duration: const Duration(seconds: 1),
      ),
    );

    // ✅ Wishlist page par navigate
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const WishlistScreen()),
    );
  }

  // ==========================================
  // 🛍️ ADD TO BAG — add + navigate to cart
  // ==========================================
  void _addToBag() {
    // Cart ma add
    if (!ProductDescriptionScreen.cartItems.any(
      (p) => p.title == widget.product.title,
    )) {
      ProductDescriptionScreen.cartItems.add(widget.product);
    }

    // SnackBar
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${widget.product.title} added to bag'),
        duration: const Duration(seconds: 1),
      ),
    );

    // ✅ Cart page par navigate
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) =>
            const CustomScaffold(currentIndex: 5, body: CartScreen()),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final product = widget.product;

    return CustomScaffold(
      currentIndex: 1,
      showBack: true,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ================= PRODUCT IMAGE + HEART =================
              AspectRatio(
                aspectRatio: 1.0,
                child: Stack(
                  children: [
                    Container(
                      color: const Color(0xFFF7F8FA),
                      child: Image.asset(
                        product.image,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) => Center(
                          child: Icon(
                            Icons.image_not_supported_outlined,
                            color: Colors.grey.shade400,
                            size: 40,
                          ),
                        ),
                      ),
                    ),

                    //HEART ICON
                    Positioned(
                      top: 14,
                      right: 14,
                      child: GestureDetector(
                        onTap: _toggleWishlist,
                        child: Container(
                          width: 42,
                          height: 42,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.08),
                                blurRadius: 8,
                                offset: const Offset(0, 2),
                              ),
                            ],
                          ),
                          child: Icon(
                            _isWishlisted
                                ? Icons.favorite
                                : Icons.favorite_border,
                            color: _isWishlisted
                                ? const Color(0xFFE53935)
                                : const Color(0xFF1E222E),
                            size: 22,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              Padding(
                padding: const EdgeInsets.fromLTRB(20, 20, 20, 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // ============ TAG LINE ============
                    Row(
                      children: [
                        const Text(
                          'SHOP GLOW',
                          style: TextStyle(
                            fontSize: 11,
                            letterSpacing: 1.2,
                            fontWeight: FontWeight.w600,
                            color: Color(0xFF6B7280),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Container(
                          width: 4,
                          height: 4,
                          decoration: const BoxDecoration(
                            color: Color(0xFF6B7280),
                            shape: BoxShape.circle,
                          ),
                        ),
                        const SizedBox(width: 8),
                        const Flexible(
                          child: Text(
                            '4.9 (185 REVIEWS)',
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 11,
                              letterSpacing: 0.5,
                              color: Color(0xFF6B7280),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),

                    const Text(
                      'BY CUTEKAYA SKINCARE',
                      style: TextStyle(
                        fontSize: 11,
                        letterSpacing: 1.2,
                        color: Color(0xFF9E9DAA),
                      ),
                    ),
                    const SizedBox(height: 10),

                    Text(
                      product.title,
                      style: const TextStyle(
                        fontFamily: 'Georgia',
                        fontSize: 28,
                        fontWeight: FontWeight.w500,
                        color: Color(0xFF1E222E),
                        height: 1.2,
                      ),
                    ),
                    const SizedBox(height: 12),

                    Text(
                      product.description,
                      style: const TextStyle(
                        fontSize: 14,
                        color: Color(0xFF4A4A57),
                        height: 1.55,
                      ),
                    ),
                    const SizedBox(height: 18),

                    Row(
                      crossAxisAlignment: CrossAxisAlignment.baseline,
                      textBaseline: TextBaseline.alphabetic,
                      children: [
                        Text(
                          product.price,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF1E222E),
                          ),
                        ),
                        const SizedBox(width: 10),
                        const Flexible(
                          child: Text(
                            '50ml | 1.7 fl oz.',
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 12,
                              color: Color(0xFF8C8A96),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 24),

                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: [
                          _buildTab('Overview', 0),
                          const SizedBox(width: 24),
                          _buildTab('Ingredients', 1),
                          const SizedBox(width: 24),
                          _buildTab('How to use', 2),
                        ],
                      ),
                    ),
                    const SizedBox(height: 8),
                    Container(
                      height: 1,
                      width: double.infinity,
                      color: const Color(0xFFE8E8EE),
                    ),
                    const SizedBox(height: 20),

                    _buildTabContent(),

                    const SizedBox(height: 20),

                    Row(
                      children: [
                        Expanded(
                          child: _buildFeatureCard(
                            Icons.change_history,
                            '100% VEGAN',
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: _buildFeatureCard(
                            Icons.favorite,
                            'CRUELTY FREE',
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: _buildFeatureCard(
                            Icons.water_drop,
                            'PARABEN FREE',
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 24),

                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(20),
                      color: const Color(0xFFF1F4FE),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'PRODUCT HIGHLIGHTS',
                            style: TextStyle(
                              fontSize: 12,
                              letterSpacing: 2.0,
                              fontWeight: FontWeight.w600,
                              color: Color(0xFF1E222E),
                            ),
                          ),
                          const SizedBox(height: 16),
                          _buildHighlight('Morning & Night Use'),
                          const SizedBox(height: 10),
                          _buildHighlight('Dermatologist Tested'),
                          const SizedBox(height: 10),
                          _buildHighlight('Sustainable glass packaging'),
                        ],
                      ),
                    ),
                    const SizedBox(height: 24),

                    // ============ ADD TO BAG ============
                    SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: OutlinedButton(
                        onPressed: _addToBag,
                        style: OutlinedButton.styleFrom(
                          backgroundColor: Colors.white,
                          foregroundColor: const Color(0xFF1E222E),
                          side: const BorderSide(
                            color: Color(0xFF1E222E),
                            width: 1.2,
                          ),
                          shape: const RoundedRectangleBorder(
                            borderRadius: BorderRadius.zero,
                          ),
                        ),
                        child: const Text(
                          'ADD TO BAG',
                          style: TextStyle(
                            fontSize: 12,
                            letterSpacing: 2.0,
                            fontWeight: FontWeight.w600,
                            color: Color(0xFF1E222E),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),

                    // ============ BUY NOW ============
                    SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => ShippingAddressScreen(
                                product: widget.product,
                              ),
                            ),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF181F34),
                          foregroundColor: Colors.white,
                          elevation: 0,
                          shape: const RoundedRectangleBorder(
                            borderRadius: BorderRadius.zero,
                          ),
                        ),
                        child: const Text(
                          'BUY NOW',
                          style: TextStyle(
                            fontSize: 12,
                            letterSpacing: 2.0,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 24),

                    Row(
                      children: [
                        const Expanded(
                          child: Text(
                            'View more products you may like',
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontFamily: 'Georgia',
                              fontSize: 20,
                              fontWeight: FontWeight.w500,
                              color: Color(0xFF1E222E),
                            ),
                          ),
                        ),
                        TextButton(
                          onPressed: () {},
                          style: TextButton.styleFrom(
                            padding: EdgeInsets.zero,
                            minimumSize: const Size(0, 0),
                            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                          ),
                          child: const Text(
                            'VIEW ALL',
                            style: TextStyle(
                              fontSize: 11,
                              letterSpacing: 1.5,
                              fontWeight: FontWeight.w600,
                              color: Color(0xFF1E222E),
                              decoration: TextDecoration.underline,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),

                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: _buildRelatedProduct(
                            imagePath: 'assets/images/Hair_Mask.png',
                            category: 'Hair Care',
                            name: 'Keratin Hair Mask',
                            price: '₹950.00',
                          ),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: _buildRelatedProduct(
                            imagePath: 'assets/images/Sun_Cream.png',
                            category: 'SUN PROTECTION',
                            name: 'Broad Spectrum Sun Cream',
                            price: '₹450.00',
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ==================================================
  // TAB CONTENT
  // ==================================================
  Widget _buildTabContent() {
    final product = widget.product;

    switch (_selectedTab) {
      case 0:
        return Text(
          product.description,
          style: const TextStyle(
            fontSize: 14,
            color: Color(0xFF4A4A57),
            height: 1.65,
          ),
        );

      case 1:
        return const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Designed for those who seek the pinnacle of botanical fitness, the Botanical Glow Serum is a high-performance multitasker that hydrates and revitalizes skin.',
              style: TextStyle(
                fontSize: 14,
                color: Color(0xFF4A4A57),
                height: 1.65,
              ),
            ),
            SizedBox(height: 16),
            Text(
              'KEY INGREDIENTS',
              style: TextStyle(
                fontSize: 12,
                letterSpacing: 2.0,
                fontWeight: FontWeight.w600,
                color: Color(0xFF1E222E),
              ),
            ),
            SizedBox(height: 12),
            _IngredientItem(
              name: 'Kakadu Plum Extract',
              benefit: 'Rich in Vitamin C — brightens & evens skin tone',
            ),
            _IngredientItem(
              name: 'Avocado Oil',
              benefit: 'Deeply nourishes & restores elasticity',
            ),
            _IngredientItem(
              name: 'Bakuchiol',
              benefit: 'Natural retinol alternative — smooths fine lines',
            ),
            _IngredientItem(
              name: 'Cold-Pressed Botanical Oils',
              benefit: 'Locks in moisture for a dewy glow',
            ),
          ],
        );

      case 2:
      default:
        return const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'A simple 4-step ritual for radiant, youthful skin.',
              style: TextStyle(
                fontSize: 14,
                color: Color(0xFF4A4A57),
                height: 1.65,
              ),
            ),
            SizedBox(height: 16),
            _StepItem(
              step: '01',
              title: 'Cleanse',
              desc: 'Wash face with Gentle Wash Foam and pat dry.',
            ),
            _StepItem(
              step: '02',
              title: 'Tone',
              desc: 'Apply a few drops of toner to balance skin pH.',
            ),
            _StepItem(
              step: '03',
              title: 'Serum',
              desc:
                  'Take 2–3 drops of Botanical Glow Serum. Warm between palms and gently press into face and neck.',
            ),
            _StepItem(
              step: '04',
              title: 'Moisturize',
              desc:
                  'Seal with Cloud Day Cream. Use morning & night for best results.',
            ),
          ],
        );
    }
  }

  // ================= HELPERS =================

  Widget _buildTab(String label, int index) {
    final active = _selectedTab == index;
    return GestureDetector(
      onTap: () => setState(() => _selectedTab = index),
      behavior: HitTestBehavior.opaque,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 4),
            child: Text(
              label,
              style: TextStyle(
                fontFamily: 'Georgia',
                fontSize: 15,
                fontWeight: active ? FontWeight.w600 : FontWeight.w400,
                color: active
                    ? const Color(0xFF1E222E)
                    : const Color(0xFF9E9DAA),
              ),
            ),
          ),
          const SizedBox(height: 4),
          AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            height: 2,
            width: active ? 70 : 0,
            color: const Color(0xFF1E222E),
          ),
        ],
      ),
    );
  }

  Widget _buildFeatureCard(IconData icon, String label) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 6),
      decoration: BoxDecoration(
        color: const Color(0xFFF1F4FE),
        borderRadius: BorderRadius.circular(2),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 18, color: const Color(0xFF1E222E)),
          const SizedBox(height: 8),
          Text(
            label,
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.3,
              color: Color(0xFF1E222E),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHighlight(String text) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.only(top: 2),
          child: Icon(Icons.check, size: 16, color: Color(0xFF1E222E)),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Text(
            text,
            style: const TextStyle(fontSize: 13, color: Color(0xFF1E222E)),
          ),
        ),
      ],
    );
  }

  Widget _buildRelatedProduct({
    required String imagePath,
    required String category,
    required String name,
    required String price,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AspectRatio(
          aspectRatio: 0.85,
          child: Container(
            color: const Color(0xFFF7F8FA),
            child: Image.asset(
              imagePath,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) => const Center(
                child: Icon(Icons.image_outlined, color: Colors.grey),
              ),
            ),
          ),
        ),
        const SizedBox(height: 10),
        Text(
          category,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(
            fontSize: 10,
            letterSpacing: 1.2,
            color: Color(0xFF9E9DAA),
          ),
        ),
        const SizedBox(height: 4),
        Text(
          name,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(
            fontFamily: 'Georgia',
            fontSize: 14,
            color: Color(0xFF1E222E),
          ),
        ),
        const SizedBox(height: 2),
        Text(
          price,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.bold,
            color: Color(0xFF1E222E),
          ),
        ),
      ],
    );
  }
}

// =========================================================
// SUB-WIDGETS
// =========================================================

class _IngredientItem extends StatelessWidget {
  final String name;
  final String benefit;

  const _IngredientItem({required this.name, required this.benefit});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.only(top: 3),
            child: Icon(Icons.circle, size: 6, color: Color(0xFF1E222E)),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF1E222E),
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  benefit,
                  style: const TextStyle(
                    fontSize: 12,
                    color: Color(0xFF6B7280),
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _StepItem extends StatelessWidget {
  final String step;
  final String title;
  final String desc;

  const _StepItem({
    required this.step,
    required this.title,
    required this.desc,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 28,
            height: 28,
            alignment: Alignment.center,
            decoration: const BoxDecoration(
              color: Color(0xFFF1F4FE),
              shape: BoxShape.circle,
            ),
            child: Text(
              step,
              style: const TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w700,
                color: Color(0xFF1E222E),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF1E222E),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  desc,
                  style: const TextStyle(
                    fontSize: 12,
                    color: Color(0xFF6B7280),
                    height: 1.5,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
