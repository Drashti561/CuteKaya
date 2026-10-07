import 'package:flutter/material.dart';
import 'dashboard.dart'; // ✅ Dashboard import

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  // 🔹 Controllers
  final TextEditingController _emailCtrl = TextEditingController();
  final TextEditingController _passwordCtrl = TextEditingController();

  // 🔹 Error
  String? _emailError;
  String? _passwordError;

  @override
  void dispose() {
    _emailCtrl.dispose();
    _passwordCtrl.dispose();
    super.dispose();
  }

  // ─────────────────────────────────────────
  // 🔹 LOGIN BUTTON ACTION
  // ─────────────────────────────────────────
  void _onLoginPressed() {
    setState(() {
      _emailError = null;
      _passwordError = null;

      bool hasError = false;

      // Email check
      if (_emailCtrl.text.trim().isEmpty) {
        _emailError = 'Please enter your email';
        hasError = true;
      } else if (!_emailCtrl.text.contains('@')) {
        _emailError = 'Please enter a valid email';
        hasError = true;
      }

      // Password check
      if (_passwordCtrl.text.isEmpty) {
        _passwordError = 'Please enter your password';
        hasError = true;
      } else if (_passwordCtrl.text.length < 6) {
        _passwordError = 'Password must be at least 6 characters';
        hasError = true;
      }

      // ✅ If all good → navigate to Dashboard
      if (!hasError) {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => const DashboardPage(),
          ),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 28.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 40),

              // 🔹 LOGO
              Image.asset(
                'assets/CuteKaya_Logo.jpeg',
                height: 110,
                fit: BoxFit.contain,
                errorBuilder: (c, e, s) => Container(
                  height: 110,
                  width: 110,
                  color: const Color(0xFF0A1F33),
                  child: const Icon(Icons.spa, color: Colors.white, size: 50),
                ),
              ),

              const SizedBox(height: 50),

              // 🔹 EMAIL FIELD
              TextField(
                controller: _emailCtrl,
                keyboardType: TextInputType.emailAddress,
                decoration: InputDecoration(
                  hintText: 'ksojitra123@gmail.com',
                  hintStyle: const TextStyle(color: Colors.grey, fontSize: 14),
                  contentPadding:
                      const EdgeInsets.symmetric(vertical: 18, horizontal: 16),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(4),
                    borderSide: BorderSide(
                      color: _emailError != null
                          ? const Color(0xFFE53935)
                          : const Color(0xFFE0E0E0),
                    ),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(4),
                    borderSide: BorderSide(
                      color: _emailError != null
                          ? const Color(0xFFE53935)
                          : const Color(0xFF0A1F33),
                    ),
                  ),
                ),
              ),

              // ✅ EMAIL ERROR
              if (_emailError != null) ...[
                const SizedBox(height: 6),
                Align(
                  alignment: Alignment.centerLeft,
                  child: Row(
                    children: [
                      const Icon(Icons.error_outline,
                          color: Color(0xFFE53935), size: 13),
                      const SizedBox(width: 5),
                      Text(
                        _emailError!,
                        style: const TextStyle(
                          fontSize: 11,
                          color: Color(0xFFE53935),
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              ],

              const SizedBox(height: 20),

              // 🔹 PASSWORD FIELD
              TextField(
                controller: _passwordCtrl,
                obscureText: true,
                decoration: InputDecoration(
                  hintText: '••••••••',
                  hintStyle: const TextStyle(color: Colors.grey, fontSize: 14),
                  contentPadding:
                      const EdgeInsets.symmetric(vertical: 18, horizontal: 16),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(4),
                    borderSide: BorderSide(
                      color: _passwordError != null
                          ? const Color(0xFFE53935)
                          : const Color(0xFFE0E0E0),
                    ),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(4),
                    borderSide: BorderSide(
                      color: _passwordError != null
                          ? const Color(0xFFE53935)
                          : const Color(0xFF0A1F33),
                    ),
                  ),
                ),
              ),

              // ✅ PASSWORD ERROR
              if (_passwordError != null) ...[
                const SizedBox(height: 6),
                Align(
                  alignment: Alignment.centerLeft,
                  child: Row(
                    children: [
                      const Icon(Icons.error_outline,
                          color: Color(0xFFE53935), size: 13),
                      const SizedBox(width: 5),
                      Text(
                        _passwordError!,
                        style: const TextStyle(
                          fontSize: 11,
                          color: Color(0xFFE53935),
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              ],

              const SizedBox(height: 30),

              // 🔹 LOGIN BUTTON
              SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton(
                  onPressed: _onLoginPressed,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF0A1F33),
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(4),
                    ),
                    elevation: 0,
                  ),
                  child: const Text(
                    'LOGIN',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 1.2,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 18),

              // 🔹 FORGOT PASSWORD
              const Text(
                'Forgot Password?',
                style: TextStyle(
                  color: Color(0xFF2C3E50),
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                ),
              ),

              const Spacer(),

              // 🔹 SIGN UP
              RichText(
                text: const TextSpan(
                  style: TextStyle(fontSize: 13, color: Color(0xFF2C3E50)),
                  children: [
                    TextSpan(text: "Don't have an account? "),
                    TextSpan(
                      text: "Sign Up",
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 40),

              // 🔹 FEATURES
              _featureText('VEGAN & CRUELTY FREE'),
              const SizedBox(height: 10),
              _featureText('ETHICALLY SOURCED'),
              const SizedBox(height: 10),
              _featureText('PARABEN FREE'),

              const SizedBox(height: 30),

              // 🔹 FOOTER
              const Text(
                '© 2024 BOTANICA OPERATIONS',
                style: TextStyle(
                  color: Color(0xFF9E9E9E),
                  fontSize: 11,
                  letterSpacing: 1.0,
                ),
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget _featureText(String text) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Icon(Icons.eco_outlined, size: 14, color: Color(0xFFBDBDBD)),
        const SizedBox(width: 8),
        Text(
          text,
          style: const TextStyle(
            color: Color(0xFFBDBDBD),
            fontSize: 11,
            letterSpacing: 1.2,
          ),
        ),
      ],
    );
  }
}
