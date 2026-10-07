import 'package:flutter/material.dart';
import 'onboarding_screen1.dart';

void main() {
  runApp(const CuteKaya());
}

class CuteKaya extends StatelessWidget {
  const CuteKaya({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'CuteKaya',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        fontFamily: 'Georgia',
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF2C1810),
          primary: const Color(0xFF2C1810),
        ),
      ),
      home: const OnboardingScreen1(),
    );
  }
}

// Temporary Home Screen
// You can replace this later with your actual Home Page.
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Text(
          'Welcome to Cute Kaya & Flocare',
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontFamily: 'Georgia',
            fontSize: 22,
            color: Color(0xFF202A49),
          ),
        ),
      ),
    );
  }
}
