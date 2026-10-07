import 'package:flutter/material.dart';
import 'package:cutekaya/custom_scaffold.dart';

class CollectionsScreen extends StatelessWidget {
  const CollectionsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      currentIndex: 1, // Shop / Collections ટેબ સક્રિય
      body: SingleChildScrollView(
        child: Column(
          children: [
            // =========================================================
            // 1. TOP HEADER SECTION
            // =========================================================
            Container(
              color: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 24),
              child: Column(
                children: const [
                  Text(
                    'Our Collections',
                    style: TextStyle(
                      fontFamily: 'Georgia',
                      fontSize: 26,
                      fontWeight: FontWeight.w500,
                      color: Color(0xFF1E2333),
                    ),
                  ),
                  SizedBox(height: 10),
                  Text(
                    'Gourmet botanical excellence for many skin types. Experience the ritual of pure botanical extracts.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 11,
                      height: 1.45,
                      color: Color(0xFF7A7886),
                    ),
                  ),
                ],
              ),
            ),

            // =========================================================
            // 2. MAIN COLLECTIONS LIST
            // =========================================================
            Container(
              color: const Color(0xFFFAF7F5),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
              child: Column(
                children: [
                  // CARD 1: Cleansers
                  _buildCollectionCard(
                    imagePath: 'assets/images/Ubtan_Facewash.png',
                    title: 'Cleansers',
                    description:
                        'Gentle yet effective cleansing for radiant skin.',
                    alignment: Alignment.bottomLeft,
                  ),

                  const SizedBox(height: 18),

                  // CARD 2: Serums
                  _buildCollectionCard(
                    imagePath: 'assets/images/hair_serum.png',
                    title: 'Serums',
                    description:
                        'Potent botanical elixirs for intensive skin care.',
                    alignment: Alignment.bottomLeft,
                  ),

                  const SizedBox(height: 18),

                  // CARD 3: Moisturizers
                  _buildCollectionCard(
                    imagePath: 'assets/images/Neem_Soap.png',
                    title: 'Moisturizers',
                    description: 'Hydration for every skin type.',
                    alignment: Alignment.bottomLeft,
                  ),

                  const SizedBox(height: 18),

                  // CARD 4: Sun Care
                  _buildCollectionCard(
                    imagePath: 'assets/images/Sun_Cream.png',
                    title: 'Sun Care',
                    alignment: Alignment.bottomLeft,
                    description:
                        'Protect your skin with our lightweight, broad-spectrum SPF.',
                  ),

                  const SizedBox(height: 36),

                  // =========================================================
                  // 3. THE PURITY PROMISE CARD
                  // =========================================================
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 32,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: const Color(0xFFF0EBE6)),
                    ),
                    child: Column(
                      children: [
                        const Icon(
                          Icons.view_in_ar_outlined,
                          size: 28,
                          color: Color(0xFF1E2333),
                        ),
                        const SizedBox(height: 14),
                        const Text(
                          'The Purity Promise',
                          style: TextStyle(
                            fontFamily: 'Georgia',
                            fontSize: 22,
                            fontWeight: FontWeight.w500,
                            color: Color(0xFF1E2333),
                          ),
                        ),
                        const SizedBox(height: 12),
                        const Text(
                          'Every category features our signature botanical blends, sourced sustainably and crafted for maximum efficacy without compromise.',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 11,
                            height: 1.5,
                            color: Color(0xFF7A7886),
                          ),
                        ),
                        const SizedBox(height: 28),

                        // Badges 2x2 Grid (RenderFlex Overflow Fix)
                        Row(
                          children: const [
                            _PromiseBadge(title: 'VEGAN'),
                            _PromiseBadge(title: 'CRUELTY FREE'),
                          ],
                        ),
                        const SizedBox(height: 18),
                        Row(
                          children: const [
                            _PromiseBadge(title: 'PARABEN FREE'),
                            _PromiseBadge(title: 'SUSTAINABLY SOURCED'),
                          ],
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 36),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // =========================================================
  // HELPER: COLLECTION CARD
  // =========================================================
  Widget _buildCollectionCard({
    required String imagePath,
    required String title,
    String? subtitle,
    String? description,
    String? buttonText,
    String? linkText,
    Alignment alignment = Alignment.bottomLeft,
    bool isTextDark = false,
  }) {
    final textColor = isTextDark ? const Color(0xFF1E2333) : Colors.white;

    return Container(
      height: 220,
      width: double.infinity,
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(8)),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(8),
        child: Stack(
          children: [
            // Background Image
            Positioned.fill(
              child: Image.asset(
                imagePath,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => Container(
                  color: const Color(0xFFEFECE8),
                  child: const Icon(
                    Icons.image,
                    color: Colors.black26,
                    size: 40,
                  ),
                ),
              ),
            ),

            // Gradient Overlay for Readability (if text is white)
            if (!isTextDark)
              Positioned.fill(
                child: Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Colors.transparent,
                        Colors.black.withOpacity(0.55),
                      ],
                    ),
                  ),
                ),
              ),

            // Overlay Content
            Padding(
              padding: const EdgeInsets.all(18),
              child: Align(
                alignment: alignment,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: alignment == Alignment.topRight
                      ? CrossAxisAlignment.end
                      : CrossAxisAlignment.start,
                  children: [
                    if (subtitle != null &&
                        alignment != Alignment.topRight) ...[
                      Text(
                        subtitle,
                        style: TextStyle(
                          fontSize: 8.5,
                          letterSpacing: 1.6,
                          fontWeight: FontWeight.w600,
                          color: textColor.withOpacity(0.85),
                        ),
                      ),
                      const SizedBox(height: 2),
                    ],

                    Text(
                      title,
                      style: TextStyle(
                        fontFamily: 'Georgia',
                        fontSize: 22,
                        fontWeight: FontWeight.w500,
                        color: textColor,
                      ),
                    ),

                    if (subtitle != null &&
                        alignment == Alignment.topRight) ...[
                      const SizedBox(height: 2),
                      Text(
                        subtitle,
                        style: TextStyle(
                          fontSize: 9.5,
                          letterSpacing: 0.8,
                          color: textColor.withOpacity(0.8),
                        ),
                      ),
                    ],

                    if (description != null) ...[
                      const SizedBox(height: 4),
                      SizedBox(
                        width: 170,
                        child: Text(
                          description,
                          style: TextStyle(
                            fontSize: 10,
                            height: 1.3,
                            color: textColor.withOpacity(0.9),
                          ),
                        ),
                      ),
                    ],

                    if (buttonText != null) ...[
                      const SizedBox(height: 12),
                      ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white,
                          foregroundColor: const Color(0xFF1E2333),
                          elevation: 0,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 8,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(2),
                          ),
                        ),
                        child: Text(
                          buttonText,
                          style: const TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],

                    if (linkText != null) ...[
                      const SizedBox(height: 8),
                      Text(
                        linkText,
                        style: TextStyle(
                          fontSize: 9.5,
                          letterSpacing: 1.2,
                          fontWeight: FontWeight.bold,
                          color: textColor,
                          decoration: TextDecoration.underline,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// =========================================================
// HELPER: PROMISE BADGE (Expanded Fix Applied)
// =========================================================
class _PromiseBadge extends StatelessWidget {
  final String title;

  const _PromiseBadge({required this.title});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Text(
        title,
        textAlign: TextAlign.center,
        style: const TextStyle(
          fontSize: 9,
          letterSpacing: 1.2,
          fontWeight: FontWeight.w700,
          color: Color(0xFF1E2333),
        ),
      ),
    );
  }
}
