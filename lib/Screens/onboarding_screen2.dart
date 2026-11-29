import 'dart:ui';
import 'package:flutter/material.dart';
import '../register.dart';
import '../login.dart';

class OnboardingScreen2 extends StatelessWidget {
  const OnboardingScreen2({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: const Color(0xFFFBFBFE),
      body: Stack(
        children: [
          // =========================================================
          // 1. TOP HERO IMAGE
          // =========================================================
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            height: size.height * 0.46,
            child: Image.asset(
              'assets/images/onboarding2.png',
              fit: BoxFit.cover,
            ),
          ),

          // =========================================================
          // 2. TRANSLUCENT FROSTED TOP TAB / OVERLAY (DESIGN ACCORDING)
          // =========================================================
          Positioned(
            top: size.height * 0.395,
            left: 20,
            right: 20,
            height: 60,
            child: ClipRRect(
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(22),
                topRight: Radius.circular(22),
              ),
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.65),
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(22),
                      topRight: Radius.circular(22),
                    ),
                  ),
                ),
              ),
            ),
          ),

          // =========================================================
          // 3. MAIN WHITE CONTENT SHEET
          // =========================================================
          Positioned.fill(
            top: size.height * 0.435,
            child: Container(
              color: const Color(0xFFFDFDFE),
              child: SafeArea(
                top: false,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Column(
                    children: [
                      // TITLE
                      const Text(
                        'Welcome to Flocare & Cutekaya',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontFamily: 'Georgia',
                          fontSize: 25,
                          height: 1.25,
                          fontWeight: FontWeight.w400,
                          color: Color(0xFF14151F),
                        ),
                      ),

                      const SizedBox(height: 12),

                      // INTRO TEXT
                      const Text(
                        'Discover the power of nature for radiant,\nbalanced skin. Experience the quiet luxury of\nbotanical skincare.',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 11,
                          height: 1.45,
                          color: Color(0xFF6B6977),
                        ),
                      ),

                      const SizedBox(height: 18),

                      // SECTION SUB-HEADER
                      const Text(
                        'BOTANICAL PURITY',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 8.5,
                          letterSpacing: 2.0,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF8E8C9A),
                        ),
                      ),

                      const SizedBox(height: 8),

                      // SECTION TITLE
                      const Text(
                        'Pure Botanical Beauty',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontFamily: 'Georgia',
                          fontSize: 21,
                          fontWeight: FontWeight.w500,
                          color: Color(0xFF14151F),
                        ),
                      ),

                      const SizedBox(height: 12),

                      // DESCRIPTION TEXT
                      const Text(
                        'Discover the power of nature-infused\ncosmetics for your radiant skin. Our\ncollection is curated for those who seek\nefficacy without compromise.',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 11,
                          height: 1.45,
                          color: Color(0xFF6B6977),
                        ),
                      ),

                      const SizedBox(height: 18),

                      // BADGES
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          _buildBadge(icon: Icons.eco_outlined, label: 'Vegan'),
                          const SizedBox(width: 14),
                          _buildBadge(
                            icon: Icons.science_outlined,
                            label: 'Lab Tested',
                          ),
                        ],
                      ),

                      const Spacer(),

                      // NEXT BUTTON -> REDIRECTS TO REGISTER SCREEN
                      SizedBox(
                        width: double.infinity,
                        height: 50,
                        child: ElevatedButton(
                          onPressed: () {
                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const RegisterScreen(),
                              ),
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF05070E),
                            foregroundColor: Colors.white,
                            elevation: 0,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(26),
                            ),
                          ),
                          child: const Text(
                            'Next',
                            style: TextStyle(
                              fontSize: 13.5,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 18),

                      // SKIP BUTTON -> REDIRECTS TO LOGIN SCREEN
                      GestureDetector(
                        onTap: () {
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const LoginScreen(),
                            ),
                          );
                        },
                        child: const Text(
                          'SKIP',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 9.5,
                            letterSpacing: 2.2,
                            fontWeight: FontWeight.w600,
                            color: Color(0xFF7A7987),
                          ),
                        ),
                      ),

                      const SizedBox(height: 24),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  static Widget _buildBadge({required IconData icon, required String label}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 7),
      decoration: BoxDecoration(
        color: const Color(0xFFF1F3FA),
        borderRadius: BorderRadius.circular(22),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 13, color: const Color(0xFF2E303D)),
          const SizedBox(width: 6),
          Text(
            label,
            style: const TextStyle(
              fontSize: 10.5,
              fontWeight: FontWeight.w500,
              color: Color(0xFF2E303D),
            ),
          ),
        ],
      ),
    );
  }
}
