import 'package:flutter/material.dart';

class RewardsScreen extends StatelessWidget {
  const RewardsScreen({super.key});

  // Define custom colors from the design
  final Color _darkNavy = const Color(0xFF131D31);
  final Color _textGrey = const Color(0xFF6B7280);
  final Color _lightGreyBorder = const Color(0xFFE5E7EB);
  final Color _offWhiteCard = const Color(0xFFF8F9FA);

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 10),

            // --- Header Section ---
            Text(
              "MEMBER PRIVILEGES",
              style: TextStyle(
                fontSize: 10,
                letterSpacing: 1.5,
                fontWeight: FontWeight.w500,
                color: Colors.grey[500],
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              "Exclusive\nRewards",
              style: TextStyle(
                fontSize: 40,
                height: 1.1,
                fontWeight: FontWeight.w400,
                fontFamily: 'Serif', // Uses device's default serif font
                color: Color(0xFF1A1A1A),
              ),
            ),
            const SizedBox(height: 16),
            // Underline decoration
            Container(width: 70, height: 1, color: _lightGreyBorder),
            const SizedBox(height: 30),

            // --- Card 1: BotanicalB5 Promo ---
            _buildPromoCard(),

            const SizedBox(height: 24),

            // --- Card 2: Free Keratin Hair Mask ---
            _buildProductCard(),

            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  // ==========================================
  // CARD 1: Botanical B5
  // ==========================================
  Widget _buildPromoCard() {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: _offWhiteCard,
        borderRadius: BorderRadius.circular(4),
        border: Border.all(color: _lightGreyBorder, width: 0.5),
      ),
      child: Stack(
        children: [
          // Background Watermark/Shadow Effect (Simulated)
          Positioned(
            right: -20,
            bottom: -10,
            child: Opacity(
              opacity: 0.05,
              child: Icon(Icons.spa, size: 180, color: Colors.black),
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Tag
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey.shade400),
                    color: Colors.transparent,
                  ),
                  child: const Text(
                    "SALE ENDS SOON",
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w500,
                      letterSpacing: 0.5,
                    ),
                  ),
                ),
                const SizedBox(height: 20),

                // Title
                const Text(
                  "BotanicalB5 — 15% off your first ritual",
                  style: TextStyle(
                    fontSize: 24,
                    height: 1.2,
                    fontFamily: 'Serif',
                    fontWeight: FontWeight.w400,
                    color: Color(0xFF1A1A1A),
                  ),
                ),
                const SizedBox(height: 12),

                // Description
                Text(
                  "Embark on your journey of botanical purity. Applicable on all full size essentials and signature sets.",
                  style: TextStyle(fontSize: 14, height: 1.5, color: _textGrey),
                ),
                const SizedBox(height: 24),

                // Copy Code Button (Dark)
                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: _darkNavy,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(0),
                      ),
                      elevation: 0,
                    ),
                    child: const Text(
                      "COUPON CODE: K15",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 13,
                        letterSpacing: 1.0,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
                // ❌ Removed: GET RITUAL B5 Button
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ==========================================
  // CARD 2: Free Keratin Hair Mask
  // ==========================================
  Widget _buildProductCard() {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(4),
        border: Border.all(color: _lightGreyBorder, width: 0.5),
      ),
      child: Column(
        children: [
          // Product Image Area
          Container(
            height: 320,
            width: double.infinity,
            color: const Color(0xFFF4EFEA), // Beige background
            child: Stack(
              alignment: Alignment.center,
              children: [
                // Simulated Leaf Shadows (Background)
                Positioned(
                  left: 20,
                  top: 20,
                  child: Icon(
                    Icons.eco,
                    size: 100,
                    color: Colors.black.withOpacity(0.03),
                  ),
                ),
                Positioned(
                  right: 20,
                  bottom: 20,
                  child: Icon(
                    Icons.eco,
                    size: 120,
                    color: Colors.black.withOpacity(0.04),
                  ),
                ),

                // Product Image (Placeholder)
                // Replace this with your actual Image.asset('assets/images/keratin_jar.png')
                Image.network(
                  'https://images.unsplash.com/photo-1620916566398-39f1143ab7be?auto=format&fit=crop&q=80&w=300',
                  height: 200,
                  fit: BoxFit.contain,
                  errorBuilder: (context, error, stackTrace) => const Icon(
                    Icons.shopping_bag,
                    size: 100,
                    color: Colors.grey,
                  ),
                ),
              ],
            ),
          ),

          // Product Details
          Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              children: [
                Text(
                  "PURITY PROMISE",
                  style: TextStyle(
                    fontSize: 10,
                    letterSpacing: 1.5,
                    fontWeight: FontWeight.w600,
                    color: Colors.grey[500],
                  ),
                ),
                const SizedBox(height: 12),

                const Text(
                  "Free Keratin Hair Mask",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 22,
                    fontFamily: 'Serif',
                    fontWeight: FontWeight.w400,
                    color: Color(0xFF1A1A1A),
                  ),
                ),
                const SizedBox(height: 12),

                Text(
                  "Complimentary with every order exceeding ₹150. Enhance your daily massage ritual.",
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 14, height: 1.5, color: _textGrey),
                ),
                // ❌ Removed: Apply at Checkout Button
              ],
            ),
          ),
        ],
      ),
    );
  }
}
