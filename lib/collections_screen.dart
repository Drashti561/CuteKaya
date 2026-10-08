import 'package:flutter/material.dart';
import 'package:cutekaya/custom_scaffold.dart';
import 'package:cutekaya/product.dart';
import 'package:cutekaya/product_description.dart';

class CollectionsScreen extends StatelessWidget {
  const CollectionsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      currentIndex: 1,
      showBack: true,
      body: SingleChildScrollView(
        child: Column(
          children: [
            // =========================================================
            // 1. TOP HEADER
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
            // 2. COLLECTIONS LIST
            // =========================================================
            Container(
              color: const Color(0xFFFAF7F5),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
              child: Column(
                children: [
                  // Cleansers
                  _buildCollectionCard(
                    context: context,
                    imagePath: 'assets/images/Ubtan_Facewash.png',
                    title: 'Cleansers',
                    description:
                        'Gentle yet effective cleansing for radiant skin.',
                  ),

                  const SizedBox(height: 18),

                  // Serums
                  _buildCollectionCard(
                    context: context,
                    imagePath: 'assets/images/hair_serum.png',
                    title: 'Serums',
                    description:
                        'Potent botanical elixirs for intensive skin care.',
                  ),

                  const SizedBox(height: 18),

                  // Moisturizers
                  _buildCollectionCard(
                    context: context,
                    imagePath: 'assets/images/lotion.png',
                    title: 'Moisturizers',
                    description: 'Hydration for every skin type.',
                  ),

                  const SizedBox(height: 18),

                  // Sun Care
                  _buildCollectionCard(
                    context: context,
                    imagePath: 'assets/images/Sun_Cream.png',
                    title: 'Sun Care',
                    description:
                        'Protect your skin with our lightweight, broad-spectrum SPF.',
                  ),

                  const SizedBox(height: 18),

                  // Hair Care
                  _buildCollectionCard(
                    context: context,
                    imagePath: 'assets/images/Spa_Concept.png',
                    title: 'Hair Care',
                    description:
                        'Protect your hair with our nourishing hair care products.',
                  ),

                  const SizedBox(height: 36),

                  // =========================================================
                  // 3. PURITY PROMISE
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
  // ✅ COLLECTION CARD — click → Product Description
  // =========================================================
  Widget _buildCollectionCard({
    required BuildContext context,
    required String imagePath,
    required String title,
    String? subtitle,
    String? description,
    Alignment alignment = Alignment.bottomLeft,
    bool isTextDark = false,
  }) {
    final textColor = isTextDark ? const Color(0xFF1E2333) : Colors.white;

    return GestureDetector(
      onTap: () {
        // Product banavo
        final product = Product(
          image: imagePath,
          title: title,
          subtitle: subtitle ?? 'COLLECTION',
          price: '₹350.00',
          description:
              description ??
              'Experience our finest botanical formula crafted to transform your skin naturally.',
          tag: null,
        );

        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ProductDescriptionScreen(product: product),
          ),
        );
      },
      behavior: HitTestBehavior.opaque,
      child: Container(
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

              // Gradient Overlay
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

              // Content
              Padding(
                padding: const EdgeInsets.all(18),
                child: Align(
                  alignment: alignment,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (subtitle != null) ...[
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

                      if (description != null) ...[
                        const SizedBox(height: 4),
                        SizedBox(
                          width: 200,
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
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// =========================================================
// PROMISE BADGE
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
