import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'register.dart';
import 'home.dart';
import 'forgot_password.dart';
import 'services/login_api.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  bool _obscurePassword = true;
  bool _isLoading = false;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  String? _validateEmail(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Please enter your email';
    }

    final emailRegex = RegExp(r'^[\w\.\-]+@([\w\-]+\.)+[a-zA-Z]{2,}$');

    if (!emailRegex.hasMatch(value.trim())) {
      return 'Please enter a valid email address';
    }

    return null;
  }

  String? _validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter your password';
    }

    if (value.length < 6) {
      return 'Password must be at least 6 characters';
    }

    return null;
  }

  // USER ID RESPONSE MATHI FIND KARVA
  int? _getUserId(Map<String, dynamic> result) {
    int? parseId(dynamic value) {
      if (value == null) return null;
      return int.tryParse(value.toString());
    }

    int? userId = parseId(result['user_id']);

    userId ??= parseId(result['id']);

    final user = result['user'];

    if (user is Map) {
      userId ??= parseId(user['user_id']);
      userId ??= parseId(user['id']);
    }

    final data = result['data'];

    if (data is Map) {
      userId ??= parseId(data['user_id']);
      userId ??= parseId(data['id']);

      final nestedUser = data['user'];

      if (nestedUser is Map) {
        userId ??= parseId(nestedUser['user_id']);
        userId ??= parseId(nestedUser['id']);
      }
    }

    if (userId != null && userId > 0) {
      return userId;
    }

    return null;
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() {
      _isLoading = true;
    });

    try {
      final result = await LoginApi.login(
        email: _emailController.text.trim(),
        password: _passwordController.text,
      );

      debugPrint('LOGIN API RESPONSE: $result');

      if (!mounted) return;

      if (result['success'] == true) {
        final userId = _getUserId(result);

        if (userId == null) {
          setState(() {
            _isLoading = false;
          });

          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('User ID not received from server')),
          );

          return;
        }

        final prefs = await SharedPreferences.getInstance();

        // USER ID SAVE
        await prefs.setInt('user_id', userId);
        await prefs.setInt('id', userId);

        debugPrint('USER ID SAVED: $userId');

        if (!mounted) return;

        setState(() {
          _isLoading = false;
        });

        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text('Login successful')));

        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const HomeScreen()),
        );
      } else {
        setState(() {
          _isLoading = false;
        });

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(result['message'] ?? 'Invalid email or password'),
          ),
        );
      }
    } catch (e) {
      if (!mounted) return;

      setState(() {
        _isLoading = false;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Login failed. Please try again.')),
      );

      debugPrint('Login error: $e');
    }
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
              child: Form(
                key: _formKey,
                autovalidateMode: AutovalidateMode.onUserInteraction,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 40),

                    // TOP LOGO
                    Center(
                      child: Image.asset(
                        'assets/images/logo.png',
                        height: 95,
                        fit: BoxFit.contain,
                        errorBuilder: (context, error, stackTrace) =>
                            const Icon(
                              Icons.spa,
                              size: 60,
                              color: Color(0xFF1B233D),
                            ),
                      ),
                    ),

                    const SizedBox(height: 55),

                    // EMAIL
                    const Text(
                      'EMAIL ADDRESS',
                      style: TextStyle(
                        fontSize: 10.5,
                        fontWeight: FontWeight.w600,
                        letterSpacing: 1.2,
                        color: Color(0xFF4C4A57),
                      ),
                    ),

                    TextFormField(
                      controller: _emailController,
                      keyboardType: TextInputType.emailAddress,
                      validator: _validateEmail,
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
                        errorBorder: UnderlineInputBorder(
                          borderSide: BorderSide(
                            color: Color(0xFFD32F2F),
                            width: 1.2,
                          ),
                        ),
                        focusedErrorBorder: UnderlineInputBorder(
                          borderSide: BorderSide(
                            color: Color(0xFFD32F2F),
                            width: 1.5,
                          ),
                        ),
                        errorStyle: TextStyle(
                          fontSize: 11,
                          color: Color(0xFFD32F2F),
                        ),
                      ),
                    ),

                    const SizedBox(height: 28),

                    // PASSWORD
                    const Text(
                      'PASSWORD',
                      style: TextStyle(
                        fontSize: 10.5,
                        fontWeight: FontWeight.w600,
                        letterSpacing: 1.2,
                        color: Color(0xFF4C4A57),
                      ),
                    ),

                    TextFormField(
                      controller: _passwordController,
                      obscureText: _obscurePassword,
                      validator: _validatePassword,
                      style: const TextStyle(
                        fontSize: 14,
                        color: Color(0xFF1B233D),
                      ),
                      decoration: InputDecoration(
                        hintText: '••••••••',
                        hintStyle: const TextStyle(
                          fontSize: 14,
                          color: Color(0xFF9896A6),
                        ),
                        isDense: true,
                        contentPadding: const EdgeInsets.only(
                          top: 8,
                          bottom: 10,
                        ),
                        suffixIcon: IconButton(
                          icon: Icon(
                            _obscurePassword
                                ? Icons.visibility_off_outlined
                                : Icons.visibility_outlined,
                            color: const Color(0xFF908E9D),
                            size: 18,
                          ),
                          onPressed: () {
                            setState(() {
                              _obscurePassword = !_obscurePassword;
                            });
                          },
                        ),
                        enabledBorder: const UnderlineInputBorder(
                          borderSide: BorderSide(
                            color: Color(0xFF555464),
                            width: 1.0,
                          ),
                        ),
                        focusedBorder: const UnderlineInputBorder(
                          borderSide: BorderSide(
                            color: Color(0xFF192038),
                            width: 1.5,
                          ),
                        ),
                        errorBorder: const UnderlineInputBorder(
                          borderSide: BorderSide(
                            color: Color(0xFFD32F2F),
                            width: 1.2,
                          ),
                        ),
                        focusedErrorBorder: const UnderlineInputBorder(
                          borderSide: BorderSide(
                            color: Color(0xFFD32F2F),
                            width: 1.5,
                          ),
                        ),
                        errorStyle: const TextStyle(
                          fontSize: 11,
                          color: Color(0xFFD32F2F),
                        ),
                      ),
                    ),

                    const SizedBox(height: 45),

                    // LOGIN BUTTON
                    SizedBox(
                      width: double.infinity,
                      height: 48,
                      child: ElevatedButton(
                        onPressed: _isLoading ? null : _submit,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF181F34),
                          foregroundColor: Colors.white,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(6),
                          ),
                        ),
                        child: _isLoading
                            ? const SizedBox(
                                height: 20,
                                width: 20,
                                child: CircularProgressIndicator(
                                  color: Colors.white,
                                  strokeWidth: 2,
                                ),
                              )
                            : const Text(
                                'LOGIN',
                                style: TextStyle(
                                  fontSize: 12.5,
                                  fontWeight: FontWeight.w600,
                                  letterSpacing: 1.5,
                                ),
                              ),
                      ),
                    ),

                    const SizedBox(height: 26),

                    // FORGOT PASSWORD & SIGN UP
                    Center(
                      child: Column(
                        children: [
                          GestureDetector(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) =>
                                      const ForgotPasswordScreen(),
                                ),
                              );
                            },
                            child: const Text(
                              'Forgot Password',
                              style: TextStyle(
                                fontSize: 11.5,
                                color: Color(0xFF565463),
                              ),
                            ),
                          ),

                          const SizedBox(height: 8),

                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Text(
                                'Don’t have an account? ',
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
                                      builder: (context) =>
                                          const RegisterScreen(),
                                    ),
                                  );
                                },
                                child: const Text(
                                  'Sign Up',
                                  style: TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.bold,
                                    color: Color(0xFF141A2D),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),

                    const Spacer(),

                    // BOTTOM FEATURES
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
