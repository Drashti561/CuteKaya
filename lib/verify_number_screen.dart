import 'package:flutter/material.dart';
import 'package:flutter/services.dart'; // Needed for input formatters

class VerifyNumberScreen extends StatefulWidget {
  const VerifyNumberScreen({super.key});

  @override
  State<VerifyNumberScreen> createState() => _VerifyNumberScreenState();
}

class _VerifyNumberScreenState extends State<VerifyNumberScreen> {
  // 4 Controllers for the 4-digit code
  final List<TextEditingController> _controllers = List.generate(4, (index) => TextEditingController());
  final List<FocusNode> _focusNodes = List.generate(4, (index) => FocusNode());

  // Custom Colors
  final Color _darkNavy = const Color(0xFF131D31);
  final Color _textGrey = const Color(0xFF6B7280);
  final Color _dividerColor = const Color(0xFFD1D5DB);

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
        automaticallyImplyLeading: false, // Hides back button to match design
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const SizedBox(height: 30),

                // --- Header ---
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
                  style: TextStyle(
                    fontSize: 16,
                    height: 1.5,
                    color: _textGrey,
                  ),
                ),
                const SizedBox(height: 60),

                // --- OTP Input Fields ---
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
                          fontSize: 24,
                          fontWeight: FontWeight.w500,
                          color: _darkNavy,
                        ),
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly,
                        ],
                        decoration: InputDecoration(
                          counterText: "", // Hides the character counter
                          contentPadding: const EdgeInsets.only(bottom: 8),
                          enabledBorder: UnderlineInputBorder(
                            borderSide: BorderSide(color: _dividerColor, width: 1.5),
                          ),
                          focusedBorder: UnderlineInputBorder(
                            borderSide: BorderSide(color: _darkNavy, width: 2.0),
                          ),
                        ),
                        onChanged: (value) {
                          if (value.isNotEmpty && index < 3) {
                            // Move to next field
                            _focusNodes[index + 1].requestFocus();
                          } else if (value.isEmpty && index > 0) {
                            // Move to previous field on backspace
                            _focusNodes[index - 1].requestFocus();
                          }
                          
                          // Optional: Auto-submit when 4th digit entered
                          if (index == 3 && value.isNotEmpty) {
                            _focusNodes[index].unfocus();
                          }
                        },
                      ),
                    );
                  }),
                ),
                const SizedBox(height: 60),

                // --- Verify Button ---
                SizedBox(
                  width: double.infinity,
                  height: 55,
                  child: ElevatedButton(
                    onPressed: () {
                      // Handle verification logic
                      String otp = _controllers.map((c) => c.text).join();
                      debugPrint("Entered OTP: $otp");
                    },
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

                // --- Resend Code ---
                Text(
                  "Didn't receive the code?",
                  style: TextStyle(fontSize: 15, color: _textGrey),
                ),
                const SizedBox(height: 12),
                GestureDetector(
                  onTap: () {
                    // Handle resend logic
                  },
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

                // --- Brand Badges ---
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    _buildBrandBadge(Icons.spa_outlined, "VEGAN"),
                    _buildBrandBadge(Icons.wash_outlined, "CRUELTY FREE"), // Using wash as placeholder for bunny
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

  // --- Helper Widgets ---

  Widget _buildBrandBadge(IconData icon, String label) {
    return Column(
      children: [
        // Using a light purple/blue tint to match the design
        Icon(icon, size: 28, color: const Color(0xFF9BA4D0)), 
        const SizedBox(height: 8),
        Text(
          label,
          style: TextStyle(
            fontSize: 10,
            letterSpacing: 1.0,
            color: const Color(0xFF9BA4D0),
          ),
        ),
      ],
    );
  }
}