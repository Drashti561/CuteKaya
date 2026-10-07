import 'package:flutter/material.dart';
import 'login.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: const Color(0xFFFBFBFE),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 28),
          child: ConstrainedBox(
            constraints: BoxConstraints(
              minHeight:
                  size.height -
                  MediaQuery.of(context).padding.top -
                  MediaQuery.of(context).padding.bottom,
            ),
            child: IntrinsicHeight(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 36),

                  // =========================================================
                  // 1. TOP LOGO
                  // =========================================================
                  Center(
                    child: Image.asset(
                      'assets/images/logo.png',
                      height: 95,
                      fit: BoxFit.contain,
                    ),
                  ),

                  const SizedBox(height: 50),

                  // =========================================================
                  // 2. INPUT FIELDS
                  // =========================================================
                  // FULL NAME FIELD
                  const Text(
                    'FULL NAME',
                    style: TextStyle(
                      fontSize: 10.5,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 1.2,
                      color: Color(0xFF4C4A57),
                    ),
                  ),
                  TextField(
                    controller: _nameController,
                    style: const TextStyle(
                      fontSize: 14,
                      color: Color(0xFF1B233D),
                    ),
                    decoration: const InputDecoration(
                      hintText: 'Krishna Sojitra',
                      hintStyle: TextStyle(
                        fontSize: 13.5,
                        color: Color(0xFF9896A6),
                      ),
                      isDense: true,
                      contentPadding: EdgeInsets.only(top: 8, bottom: 10),
                      enabledBorder: UnderlineInputBorder(
                        borderSide: BorderSide(
                          color: Color(0xFF555464),
                          width: 1.0,
                        ),
                      ),
                      focusedBorder: UnderlineInputBorder(
                        borderSide: BorderSide(
                          color: Color(0xFF192038),
                          width: 1.5,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 28),

                  // EMAIL ADDRESS FIELD
                  const Text(
                    'EMAIL ADDRESS',
                    style: TextStyle(
                      fontSize: 10.5,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 1.2,
                      color: Color(0xFF4C4A57),
                    ),
                  ),
                  TextField(
                    controller: _emailController,
                    keyboardType: TextInputType.emailAddress,
                    style: const TextStyle(
                      fontSize: 14,
                      color: Color(0xFF1B233D),
                    ),
                    decoration: const InputDecoration(
                      hintText: 'ksojitra56@gmail.com',
                      hintStyle: TextStyle(
                        fontSize: 13.5,
                        color: Color(0xFF9896A6),
                      ),
                      isDense: true,
                      contentPadding: EdgeInsets.only(top: 8, bottom: 10),
                      enabledBorder: UnderlineInputBorder(
                        borderSide: BorderSide(
                          color: Color(0xFF555464),
                          width: 1.0,
                        ),
                      ),
                      focusedBorder: UnderlineInputBorder(
                        borderSide: BorderSide(
                          color: Color(0xFF192038),
                          width: 1.5,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 28),

                  // PASSWORD FIELD
                  const Text(
                    'PASSWORD',
                    style: TextStyle(
                      fontSize: 10.5,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 1.2,
                      color: Color(0xFF4C4A57),
                    ),
                  ),
                  TextField(
                    controller: _passwordController,
                    obscureText: true,
                    style: const TextStyle(
                      fontSize: 14,
                      color: Color(0xFF1B233D),
                    ),
                    decoration: const InputDecoration(
                      hintText: '••••••••',
                      hintStyle: TextStyle(
                        fontSize: 14,
                        color: Color(0xFF9896A6),
                      ),
                      isDense: true,
                      contentPadding: EdgeInsets.only(top: 8, bottom: 10),
                      enabledBorder: UnderlineInputBorder(
                        borderSide: BorderSide(
                          color: Color(0xFF555464),
                          width: 1.0,
                        ),
                      ),
                      focusedBorder: UnderlineInputBorder(
                        borderSide: BorderSide(
                          color: Color(0xFF192038),
                          width: 1.5,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 45),

                  // =========================================================
                  // 3. CREATE ACCOUNT BUTTON -> REDIRECTS TO LOGIN SCREEN
                  // =========================================================
                  SizedBox(
                    width: double.infinity,
                    height: 48,
                    child: ElevatedButton(
                      onPressed: () {
                        // Create Account પર ક્લિક કરવાથી LoginScreen પર રીડાયરેક્ટ થશે
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const LoginScreen(),
                          ),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF181F34),
                        foregroundColor: Colors.white,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(6),
                        ),
                      ),
                      child: const Text(
                        'CREATE ACCOUNT',
                        style: TextStyle(
                          fontSize: 12.5,
                          fontWeight: FontWeight.w600,
                          letterSpacing: 1.5,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 26),

                  // =========================================================
                  // 4. LOGIN HERE LINK
                  // =========================================================
                  Center(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text(
                          'Already have an account? ',
                          style: TextStyle(
                            fontSize: 11.5,
                            color: Color(0xFF565463),
                          ),
                        ),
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
                            'Login here',
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF141A2D),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const Spacer(),

                  // =========================================================
                  // 5. BOTTOM FEATURES
                  // =========================================================
                  Center(
                    child: Column(
                      children: [
                        _buildFeatureRow(
                          icon: Icons.eco_outlined,
                          text: 'VEGAN & CRUELTY FREE',
                        ),
                        const SizedBox(height: 14),
                        _buildFeatureRow(
                          icon: Icons.spa_outlined,
                          text: 'ETHICALLY SOURCED',
                        ),
                        const SizedBox(height: 14),
                        _buildFeatureRow(
                          icon: Icons.science_outlined,
                          text: 'PARABEN FREE',
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 28),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildFeatureRow({required IconData icon, required String text}) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 13, color: const Color(0xFF908E9D)),
        const SizedBox(width: 8),
        Text(
          text,
          style: const TextStyle(
            fontSize: 9.5,
            letterSpacing: 1.4,
            fontWeight: FontWeight.w500,
            color: Color(0xFF908E9D),
          ),
        ),
      ],
    );
  }
}
