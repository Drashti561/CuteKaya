import 'package:flutter/material.dart';
import '../Screens/write_review_screen.dart';

class ReviewsScreen extends StatefulWidget {
  const ReviewsScreen({super.key});

  @override
  State<ReviewsScreen> createState() => _ReviewsScreenState();
}

class _ReviewsScreenState extends State<ReviewsScreen> {
  // Custom Colors
  final Color _darkNavy = const Color(0xFF131D31);
  final Color _textGrey = const Color(0xFF6B7280);
  final Color _lightGreyBg = const Color(0xFFF3F5F7);
  final Color _borderColor = const Color(0xFFE5E7EB);
  final Color _verifiedGreenBg = const Color(0xFFE8F3E8);
  final Color _verifiedGreenText = const Color(0xFF4A7A4A);

  // Selected filter state
  int _selectedFilterIndex = 0;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // --- Breadcrumb & Header ---
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 10),
            child: Column(
              children: [
                // Breadcrumb
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "SHOP",
                      style: TextStyle(
                        fontSize: 11,
                        letterSpacing: 1.2,
                        color: _textGrey,
                      ),
                    ),
                    Icon(Icons.chevron_right, size: 14, color: _textGrey),
                    Text(
                      "BEST SELLERS",
                      style: TextStyle(
                        fontSize: 11,
                        letterSpacing: 1.2,
                        color: _textGrey,
                      ),
                    ),
                    Icon(Icons.chevron_right, size: 14, color: _textGrey),
                    Text(
                      "REVIEWS",
                      style: TextStyle(
                        fontSize: 11,
                        letterSpacing: 1.2,
                        color: _darkNavy,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 24),
                Text(
                  "Customer\nExperiences",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 38,
                    height: 1.1,
                    fontFamily: 'Serif',
                    fontWeight: FontWeight.w400,
                    color: _darkNavy,
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  "Discover honest feedback from our community on the transformative power of CuteKaya's botanical formulations.",
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 14, height: 1.5, color: _textGrey),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),

          // --- Rating Summary Card ---
          _buildRatingSummaryCard(context),
          const SizedBox(height: 20),

          // --- Product Banner ---
          _buildProductBanner(),
          const SizedBox(height: 30),

          // --- Filters & Sorting ---
          _buildFiltersAndSorting(),
          const SizedBox(height: 20),

          // --- Reviews List ---
          _buildReviewItem(
            initials: "EM",
            name: "Eleanor M.",
            date: "October 14, 2023",
            rating: 5,
            title: "Skin feels completely renewed",
            body:
                "I've been using the Botanical Serum for three weeks now and the results are scientific. My hyperpigmentation has visibly faded, and my skin feels plumper. The fragrance is naturally earthy and subtle, not overpowering at all. It feels like a high-end spa treatment every morning.",
            hasImage: true,
            helpfulCount: 24,
            avatarColor: _darkNavy,
          ),
          _buildReviewItem(
            initials: "JW",
            name: "Julian W.",
            date: "September 28, 2023",
            rating: 4,
            title: "Exceptional Quality",
            body:
                "The absorption rate of this serum is incredible. It doesn't leave any greasy residue, which is perfect for my oily skin. I appreciate the Flocare partnership as the scientific backing gives me confidence in the natural ingredients. Minus one star only because of the premium price point, but you get what you pay for.",
            hasImage: false,
            helpfulCount: 8,
            avatarColor: _darkNavy,
          ),
          _buildReviewItem(
            initials: "S",
            name: "Sophia K.",
            date: "September 12, 2023",
            rating: 5,
            title: "Holy Grail Product",
            body:
                "Finally found a brand that balances ethics with efficacy. Cruelty-free and vegan, yet delivers results like a medical-grade product. My skin has never looked so luminous. CuteKaya has a customer for life!",
            hasImage: false,
            helpfulCount: 42,
            avatarColor: const Color(0xFFC4C9E8),
          ),

          const SizedBox(height: 40),
        ],
      ),
    );
  }

  // ==========================================
  // CARD 1: Rating Summary
  // ==========================================
  Widget _buildRatingSummaryCard(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: _borderColor),
      ),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    "4.8",
                    style: TextStyle(
                      fontSize: 52,
                      fontFamily: 'Serif',
                      fontWeight: FontWeight.w400,
                      color: _darkNavy,
                      height: 1.0,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: List.generate(
                      5,
                      (index) => Icon(Icons.star, size: 18, color: _darkNavy),
                    ),
                  ),
                ],
              ),
              const SizedBox(width: 24),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Overall Satisfaction",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: _darkNavy,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      "Based on 1,248 verified customer reviews.",
                      style: TextStyle(
                        fontSize: 13,
                        height: 1.4,
                        color: _textGrey,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 30),

          _buildRatingBar(5, 0.85, "85%"),
          _buildRatingBar(4, 0.10, "10%"),
          _buildRatingBar(3, 0.03, "3%"),
          _buildRatingBar(2, 0.01, "1%"),
          _buildRatingBar(1, 0.01, "1%"),

          const SizedBox(height: 30),

          // ✅ WRITE A REVIEW → WriteReviewScreen
          SizedBox(
            width: double.infinity,
            height: 55,
            child: ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const WriteReviewScreen(),
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: _darkNavy,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(4),
                ),
                elevation: 0,
              ),
              child: const Text(
                "WRITE A REVIEW",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 13,
                  letterSpacing: 1.0,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            "POWERED BY FLOCARE SCIENTIFIC RESEARCH",
            style: TextStyle(
              fontSize: 9,
              fontWeight: FontWeight.w600,
              letterSpacing: 0.5,
              color: _darkNavy,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRatingBar(int stars, double percentage, String percentageText) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: Row(
        children: [
          SizedBox(
            width: 30,
            child: Row(
              children: [
                Text(
                  "$stars",
                  style: TextStyle(fontSize: 13, color: _darkNavy),
                ),
                const SizedBox(width: 2),
                Icon(Icons.star_border, size: 14, color: _darkNavy),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(2),
              child: LinearProgressIndicator(
                value: percentage,
                minHeight: 6,
                backgroundColor: _lightGreyBg,
                valueColor: AlwaysStoppedAnimation<Color>(_darkNavy),
              ),
            ),
          ),
          const SizedBox(width: 16),
          SizedBox(
            width: 35,
            child: Text(
              percentageText,
              textAlign: TextAlign.right,
              style: TextStyle(fontSize: 13, color: _textGrey),
            ),
          ),
        ],
      ),
    );
  }

  // ==========================================
  // CARD 2: Product Banner
  // ==========================================
  Widget _buildProductBanner() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFF4F6FC),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 80,
            height: 80,
            color: Colors.white,
            child: Image.network(
              'https://images.unsplash.com/photo-1620916566398-39f1143ab7be?auto=format&fit=crop&q=80&w=150',
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) =>
                  const Icon(Icons.image_not_supported, color: Colors.grey),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Rejuvenating Botanical Serum",
                  style: TextStyle(
                    fontSize: 16,
                    fontFamily: 'Serif',
                    fontWeight: FontWeight.w400,
                    color: _darkNavy,
                    height: 1.2,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  "30ml / 1.0 fl oz",
                  style: TextStyle(fontSize: 13, color: _textGrey),
                ),
                const SizedBox(height: 8),
                Text(
                  "View Product Details",
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                    color: _darkNavy,
                    decoration: TextDecoration.underline,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ==========================================
  // Filter & Sorting
  // ==========================================
  Widget _buildFiltersAndSorting() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0),
      child: Column(
        children: [
          Row(
            children: [
              _buildFilterChip("All Reviews", 0),
              const SizedBox(width: 10),
              _buildFilterChip("With Photos", 1),
            ],
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                "Sort by:",
                style: TextStyle(fontSize: 15, color: _darkNavy),
              ),
              const SizedBox(width: 16),
              DropdownButton<String>(
                value: "Most Recent",
                underline: Container(),
                icon: Icon(Icons.keyboard_arrow_down, color: _darkNavy),
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: _darkNavy,
                ),
                items:
                    <String>[
                      'Most Recent',
                      'Highest Rating',
                      'Lowest Rating',
                    ].map((String value) {
                      return DropdownMenuItem<String>(
                        value: value,
                        child: Text(value),
                      );
                    }).toList(),
                onChanged: (_) {},
              ),
            ],
          ),
          const SizedBox(height: 12),
          Divider(color: _borderColor),
        ],
      ),
    );
  }

  Widget _buildFilterChip(String label, int index) {
    bool isSelected = _selectedFilterIndex == index;
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedFilterIndex = index;
        });
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        decoration: BoxDecoration(
          color: isSelected ? _darkNavy : Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: isSelected ? _darkNavy : _borderColor),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w500,
            color: isSelected ? Colors.white : _darkNavy,
          ),
        ),
      ),
    );
  }

  // ==========================================
  // Review Item
  // ==========================================
  Widget _buildReviewItem({
    required String initials,
    required String name,
    required String date,
    required int rating,
    required String title,
    required String body,
    required bool hasImage,
    required int helpfulCount,
    required Color avatarColor,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: avatarColor,
                  borderRadius: BorderRadius.circular(8),
                ),
                alignment: Alignment.center,
                child: Text(
                  initials,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      name,
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                        color: _darkNavy,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 6,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: _verifiedGreenBg,
                            borderRadius: BorderRadius.circular(2),
                          ),
                          child: Text(
                            "VERIFIED\nPURCHASE",
                            style: TextStyle(
                              fontSize: 8,
                              height: 1.1,
                              fontWeight: FontWeight.w700,
                              color: _verifiedGreenText,
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Text(
                          date,
                          style: TextStyle(fontSize: 12, color: _textGrey),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              Row(
                children: List.generate(5, (index) {
                  return Icon(
                    index < rating ? Icons.star : Icons.star_border,
                    size: 16,
                    color: _darkNavy,
                  );
                }),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            title,
            style: TextStyle(
              fontSize: 17,
              fontFamily: 'Serif',
              fontWeight: FontWeight.w600,
              color: _darkNavy,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            body,
            style: TextStyle(fontSize: 14, height: 1.6, color: _textGrey),
          ),
          if (hasImage) ...[
            const SizedBox(height: 16),
            Container(
              width: 70,
              height: 70,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(4),
                image: const DecorationImage(
                  image: NetworkImage(
                    'https://images.unsplash.com/photo-1598440947619-2c35fc9aa908?auto=format&fit=crop&q=80&w=150',
                  ),
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ],
          const SizedBox(height: 16),
          Row(
            children: [
              Icon(Icons.thumb_up_alt_outlined, size: 16, color: _darkNavy),
              const SizedBox(width: 6),
              Text(
                "Helpful ($helpfulCount)",
                style: TextStyle(fontSize: 13, color: _darkNavy),
              ),
              const SizedBox(width: 24),
              Text("Report", style: TextStyle(fontSize: 13, color: _darkNavy)),
            ],
          ),
          const SizedBox(height: 24),
          Divider(color: _borderColor),
        ],
      ),
    );
  }
}
