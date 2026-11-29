
import 'dart:async';
import 'package:flutter/material.dart';
import 'select_role_screen.dart';

class OnboardingScreen1 extends StatefulWidget {
  const OnboardingScreen1({super.key});

  @override
  State<OnboardingScreen1> createState() => _OnboardingScreen1State();
}

class _OnboardingScreen1State extends State<OnboardingScreen1> {
  Timer? _timer;

  @override
  void initState() {
    super.initState();

    // Automatically move to Select Role Screen
    _timer = Timer(const Duration(milliseconds: 2500), () {
      if (mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => const SelectRoleScreen(),
          ),
        );
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Center(
          child: Column(
            children: [
              SizedBox(height: screenHeight * 0.16),

              // ================= LOGO =================
              Image.asset(
                'assets/images/logo.png',
                width: 150,
                height: 100,
                fit: BoxFit.contain,
              ),

              const SizedBox(height: 35),

              // ================= MAIN TEXT =================
              const Text(
                'Botanical Purity',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontFamily: 'Georgia',
                  fontSize: 25,
                  fontWeight: FontWeight.w400,
                  color: Color(0xFF202A49),
                  letterSpacing: 0.2,
                ),
              ),

              const SizedBox(height: 8),

              // ================= SUBTITLE =================
              const Text(
                'Q U I E T  L U X U R Y  S K I N C A R E',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontFamily: 'Arial',
                  fontSize: 12,
                  fontWeight: FontWeight.w400,
                  color: Color(0xFF9A9A9A),
                  letterSpacing: 1.2,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
