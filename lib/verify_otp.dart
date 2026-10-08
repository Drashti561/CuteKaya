import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'reset_password_screen.dart';

class VerifyOtpScreen extends StatefulWidget {
  const VerifyOtpScreen({super.key});

  @override
  State<VerifyOtpScreen> createState() => _VerifyOtpScreenState();
}

class _VerifyOtpScreenState extends State<VerifyOtpScreen> {
  // 4 Controllers for the 4-digit OTP
  final List<TextEditingController> _controllers = List.generate(
    4,
    (index) => TextEditingController(),
  );
  final List<FocusNode> _focusNodes = List.generate(4, (index) => FocusNode());

  // Custom Colors
  final Color _darkNavy = const Color(0xFF131D31);
  final Color _textGrey = const Color(0xFF6B7280);
  final Color _dividerColor = const Color(0xFFD1D5DB);
  final Color _errorRed = const Color(0xFFD32F2F);

  // ✅ Correct OTP (demo)
  final String _correctOtp = '1234';

  // Error state
  String? _errorMessage;

  @override
  void dispose() {
    for (var controller in _controllers) {
      controller.dispose();
    }
    for (var node in _focusNodes) {
      node.dispose();
    }
    super.dispose();
  }

  // ==========================================
  // ✅ VERIFY OTP → ResetPasswordScreen
  // ==========================================
  void _verifyOtp() {
    final otp = _controllers.map((c) => c.text).join();

    // Empty check
    if (otp.length < 4) {
      setState(() {
        _errorMessage = 'Please enter the complete 4-digit code';
      });
      return;
    }

    // Correct check
    if (otp == _correctOtp) {
      setState(() => _errorMessage = null);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Verified successfully!'),
          duration: Duration(seconds: 1),
        ),
      );

      // ✅ Reset Password screen par navigate
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const ResetPasswordScreen()),
      );
    } else {
      setState(() {
        _errorMessage = 'Invalid code. Please try again.';
      });
      // Clear inputs
      for (var c in _controllers) {
        c.clear();
      }
      _focusNodes[0].requestFocus();
    }
  }

  // ==========================================
  // ✅ RESEND
  // ==========================================
  void _resendCode() {
    for (var c in _controllers) {
      c.clear();
    }
    setState(() => _errorMessage = null);
    _focusNodes[0].requestFocus();

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('New code sent'),
        duration: Duration(seconds: 1),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        scrolledUnderElevation: 0,
        surfaceTintColor: Colors.transparent,
        centerTitle: true,
        title: Image.asset(
          'assets/images/logo.png',
          height: 34,
          fit: BoxFit.contain,
          errorBuilder: (context, error, stackTrace) => const Text(
            'CuteKaya',
            style: TextStyle(
              color: Color(0xFF1B233D),
              fontWeight: FontWeight.bold,
              fontSize: 20,
              fontFamily: 'Serif',
            ),
          ),
        ),
        automaticallyImplyLeading: false,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 24.0,
              vertical: 20.0,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const SizedBox(height: 30),

                // Header
                Text(
                  "Verify Your Number",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 34,
                    fontFamily: 'Serif',
                    fontWeight: FontWeight.w400,
                    color: _darkNavy,
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  "We have sent a 4-digit code to your\nmobile number.",
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 16, height: 1.5, color: _textGrey),
                ),
                const SizedBox(height: 50),

                // ==========================================
                // OTP INPUT FIELDS
                // ==========================================
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: List.generate(4, (index) {
                    return SizedBox(
                      width: 60,
                      child: TextField(
                        controller: _controllers[index],
                        focusNode: _focusNodes[index],
                        textAlign: TextAlign.center,
                        keyboardType: TextInputType.number,
                        maxLength: 1,
                        style: TextStyle(
                          fontSize: 26,
                          fontWeight: FontWeight.w600,
                          color: _darkNavy,
                        ),
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly,
                        ],
                        decoration: InputDecoration(
                          counterText: "",
                          contentPadding: const EdgeInsets.only(bottom: 8),
                          enabledBorder: UnderlineInputBorder(
                            borderSide: BorderSide(
                              color: _errorMessage != null
                                  ? _errorRed
                                  : _dividerColor,
                              width: 1.5,
                            ),
                          ),
                          focusedBorder: UnderlineInputBorder(
                            borderSide: BorderSide(
                              color: _errorMessage != null
                                  ? _errorRed
                                  : _darkNavy,
                              width: 2.0,
                            ),
                          ),
                        ),
                        onChanged: (value) {
                          if (_errorMessage != null) {
                            setState(() => _errorMessage = null);
                          }

                          if (value.isNotEmpty && index < 3) {
                            _focusNodes[index + 1].requestFocus();
                          } else if (value.isEmpty && index > 0) {
                            _focusNodes[index - 1].requestFocus();
                          }
                        },
                      ),
                    );
                  }),
                ),

                // Error message
                if (_errorMessage != null) ...[
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.error_outline, size: 16, color: _errorRed),
                      const SizedBox(width: 6),
                      Flexible(
                        child: Text(
                          _errorMessage!,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 13,
                            color: _errorRed,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],

                const SizedBox(height: 50),

                // ==========================================
                // VERIFY BUTTON
                // ==========================================
                SizedBox(
                  width: double.infinity,
                  height: 55,
                  child: ElevatedButton(
                    onPressed: _verifyOtp,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: _darkNavy,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(4),
                      ),
                      elevation: 0,
                    ),
                    child: const Text(
                      "VERIFY",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 14,
                        letterSpacing: 1.5,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 30),

                // ==========================================
                // RESEND CODE
                // ==========================================
                Text(
                  "Didn't receive the code?",
                  style: TextStyle(fontSize: 15, color: _textGrey),
                ),
                const SizedBox(height: 12),
                GestureDetector(
                  onTap: _resendCode,
                  child: Text(
                    "Resend Code",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: _darkNavy,
                      decoration: TextDecoration.underline,
                      decorationColor: _darkNavy,
                    ),
                  ),
                ),

                const SizedBox(height: 60),
                Divider(color: _dividerColor.withOpacity(0.5)),
                const SizedBox(height: 40),

                // ==========================================
                // BRAND BADGES
                // ==========================================
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    _buildBrandBadge(Icons.spa_outlined, "VEGAN"),
                    _buildBrandBadge(Icons.wash_outlined, "CRUELTY FREE"),
                    _buildBrandBadge(Icons.water_drop_outlined, "ORGANIC"),
                  ],
                ),
                const SizedBox(height: 40),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // --- Helper ---
  Widget _buildBrandBadge(IconData icon, String label) {
    return Column(
      children: [
        Icon(icon, size: 28, color: const Color(0xFF9BA4D0)),
        const SizedBox(height: 8),
        Text(
          label,
          style: const TextStyle(
            fontSize: 10,
            letterSpacing: 1.0,
            color: Color(0xFF9BA4D0),
          ),
        ),
      ],
    );
  }
}
