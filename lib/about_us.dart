import 'package:flutter/material.dart';

class AboutUsScreen extends StatelessWidget {
  const AboutUsScreen({super.key});

  // Define colors based on the design
  final Color _titleColor = const Color(0xFF131D31); // Deep Navy
  final Color _bodyTextColor = const Color(0xFF4A4A4A);
  final Color _cardBgColor = const Color(0xFFF8F9FA);
  final Color _cardBorderColor = const Color(0xFFEEEEEE);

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
              "Our Story",
              style: TextStyle(
                fontSize: 42,
                height: 1.1,
                fontFamily: 'Serif', // Mimics the elegant font
                fontWeight: FontWeight.w400,
                color: _titleColor,
              ),
            ),
            const SizedBox(height: 24),

            // --- Main Body Paragraphs ---
            _buildParagraph(
              "Born from a deep reverence for the earth's natural rhythms, Cutekaya Cosmetics began as a quiet rebellion against the synthetic. Our roots trace back to a small, sun-drenched botanical garden, where the profound efficacy of pure, untamed ingredients was first realized.",
            ),
            const SizedBox(height: 20),
            _buildParagraph(
              "We believe that true beauty is cultivated, not manufactured. Every formula we craft is a testament to the elegant synergy between nature's raw power and modern botanical science, designed to nurture your skin in its purest form.",
            ),
            const SizedBox(height: 36),

            // --- Info Card 1: Our Mission ---
            _buildInfoCard(
              title: "Our Mission",
              content:
                  "To ethically source the most potent, natural botanicals from sustainable growers worldwide, ensuring that every drop of Cutekaya provides pure, uncompromised care for your skin and deep respect for our planet. We strive for transparency and purity in every formulation.",
              icon: Icons.spa_outlined, // Placeholder for the leaf watermark
              iconAlignment: Alignment.topRight,
            ),
            const SizedBox(height: 20),

            // --- Info Card 2: Our Vision ---
            _buildInfoCard(
              title: "Our Vision",
              content:
                  "To redefine the luxury skincare landscape by proving that scientific efficacy and natural elegance are not mutually exclusive. We envision a future where natural beauty leads the industry, setting a new standard for holistic, conscious self-care.",
              icon: Icons.eco_outlined, // Placeholder for the leaf watermark
              iconAlignment: Alignment.bottomRight,
            ),
            const SizedBox(height: 30),

            // --- Banner Section: Purely Botanical ---
            _buildBotanicalBanner(),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  // --- Helper Widgets ---

  Widget _buildParagraph(String text) {
    return Text(
      text,
      style: TextStyle(
        fontSize: 15,
        height: 1.6,
        color: _bodyTextColor,
        fontWeight: FontWeight.w400,
      ),
    );
  }

  Widget _buildInfoCard({
    required String title,
    required String content,
    required IconData icon,
    required Alignment iconAlignment,
  }) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: _cardBgColor,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: _cardBorderColor, width: 1.0),
      ),
      child: Stack(
        children: [
          // Faint background watermark icon
          Positioned(
            top: iconAlignment == Alignment.topRight ? -20 : null,
            bottom: iconAlignment == Alignment.bottomRight ? -20 : null,
            right: -20,
            child: Opacity(
              opacity: 0.04, // Very faint
              child: Icon(icon, size: 140, color: Colors.black),
            ),
          ),

          // Content
          Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 24,
                    fontFamily: 'Serif',
                    fontWeight: FontWeight.w400,
                    color: _titleColor,
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  content,
                  style: TextStyle(
                    fontSize: 14,
                    height: 1.6,
                    color: _bodyTextColor,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBotanicalBanner() {
    return Container(
      width: double.infinity,
      height: 160,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        // Using a gradient to simulate the soft, blurred background in the image
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xFFD8DFE8), // Light greyish blue
            Color(0xFFE8E5DD), // Light beige
          ],
        ),
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Simulated blurred botanical image overlay
          // In a real app, replace this with:
          // Image.asset('assets/images/botanical_banner.png', fit: BoxFit.cover)
          Opacity(
            opacity: 0.2,
            child: Icon(Icons.local_florist, size: 200, color: Colors.white),
          ),

          // Text Content
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "Purely Botanical",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 28,
                    fontFamily: 'Serif',
                    fontWeight: FontWeight.w400,
                    color: _titleColor,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  "Cultivated with care, crafted with science.",
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 14, color: _bodyTextColor),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
