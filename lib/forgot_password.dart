import 'package:flutter/material.dart';
import 'verify_otp.dart';

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _emailController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  // ==========================================
  // ✅ EMAIL VALIDATOR
  // ==========================================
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

  // ==========================================
  // ✅ SEND OTP → VerifyOtpScreen
  // ==========================================
  void _sendOtp() {
    if (_formKey.currentState!.validate()) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('OTP sent to your email'),
          duration: Duration(seconds: 1),
        ),
      );

      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const VerifyOtpScreen()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F8FC),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: Center(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Form(
                    key: _formKey,
                    autovalidateMode: AutovalidateMode.onUserInteraction,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 28,
                        vertical: 36,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(4),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.04),
                            blurRadius: 18,
                            offset: const Offset(0, 6),
                          ),
                        ],
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          // =====================================================
                          // 1. TOP ICON
                          // =====================================================
                          Container(
                            width: 58,
                            height: 58,
                            decoration: BoxDecoration(
                              color: const Color(0xFFE8EEF9),
                              borderRadius: BorderRadius.circular(14),
                            ),
                            child: const Icon(
                              Icons.lock_reset_rounded,
                              size: 30,
                              color: Color(0xFF1E2843),
                            ),
                          ),

                          const SizedBox(height: 24),

                          // =====================================================
                          // 2. TITLE & SUBTITLE
                          // =====================================================
                          const Text(
                            'Forgot Password?',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontFamily: 'Georgia',
                              fontSize: 26,
                              fontWeight: FontWeight.w600,
                              color: Color(0xFF181F34),
                            ),
                          ),

                          const SizedBox(height: 12),

                          const Text(
                            'Enter your email address and we will\nsend you a link to reset your\npassword.',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 12.5,
                              height: 1.5,
                              color: Color(0xFF6B6978),
                            ),
                          ),

                          const SizedBox(height: 32),

                          // =====================================================
                          // 3. EMAIL FIELD
                          // =====================================================
                          Align(
                            alignment: Alignment.centerLeft,
                            child: Text(
                              'EMAIL ADDRESS',
                              style: TextStyle(
                                fontSize: 10,
                                fontWeight: FontWeight.w600,
                                letterSpacing: 1.2,
                                color: const Color(0xFF4C4A57).withOpacity(0.9),
                              ),
                            ),
                          ),
                          TextFormField(
                            controller: _emailController,
                            keyboardType: TextInputType.emailAddress,
                            validator: _validateEmail,
                            style: const TextStyle(
                              fontSize: 13.5,
                              color: Color(0xFF1B233D),
                            ),
                            decoration: const InputDecoration(
                              hintText: 'e.g. support@cutekaya.com',
                              hintStyle: TextStyle(
                                fontSize: 13,
                                color: Color(0xFFB1B0BC),
                              ),
                              isDense: true,
                              contentPadding: EdgeInsets.only(
                                top: 8,
                                bottom: 8,
                              ),
                              enabledBorder: UnderlineInputBorder(
                                borderSide: BorderSide(
                                  color: Color(0xFF676575),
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

                          const SizedBox(height: 32),

                          // =====================================================
                          // 4. SEND OTP BUTTON
                          // =====================================================
                          SizedBox(
                            width: double.infinity,
                            height: 48,
                            child: ElevatedButton(
                              onPressed: _sendOtp,
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xFF181F34),
                                foregroundColor: Colors.white,
                                elevation: 0,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(4),
                                ),
                              ),
                              child: const Text(
                                'SEND OTP',
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                  letterSpacing: 1.4,
                                ),
                              ),
                            ),
                          ),

                          const SizedBox(height: 28),

                          // =====================================================
                          // 5. BACK TO LOGIN
                          // =====================================================
                          GestureDetector(
                            onTap: () => Navigator.pop(context),
                            child: const Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  Icons.arrow_back,
                                  size: 15,
                                  color: Color(0xFF3B3946),
                                ),
                                SizedBox(width: 6),
                                Text(
                                  'Back to Login',
                                  style: TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w500,
                                    color: Color(0xFF3B3946),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),

            // =========================================================
            // 6. FOOTER
            // =========================================================
            Padding(
              padding: const EdgeInsets.only(bottom: 24, left: 16, right: 16),
              child: Text(
                '© 2026 CUTEKAYA COSMETICS. PURE. BOTANICAL. TIMELESS.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 8.5,
                  letterSpacing: 1.2,
                  fontWeight: FontWeight.w500,
                  color: const Color(0xFF888694).withOpacity(0.9),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
