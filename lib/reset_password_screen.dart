import 'package:flutter/material.dart';

class ResetPasswordScreen extends StatefulWidget {
  const ResetPasswordScreen({super.key});

  @override
  State<ResetPasswordScreen> createState() => _ResetPasswordScreenState();
}

class _ResetPasswordScreenState extends State<ResetPasswordScreen> {
  final TextEditingController _newPasswordController = TextEditingController();
  final TextEditingController _confirmPasswordController =
      TextEditingController();

  // Visibility toggles
  bool _isNewPasswordVisible = false;
  bool _isConfirmPasswordVisible = false;

  // Custom Colors
  final Color _darkNavy = const Color(0xFF131D31);
  final Color _textGrey = const Color(0xFF6B7280);
  final Color _borderColor = const Color(0xFFE5E7EB);
  final Color _labelGrey = const Color(0xFF9CA3AF);

  @override
  void dispose() {
    _newPasswordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 20),

            // --- Header Section ---
            Text(
              "Reset Password",
              style: TextStyle(
                fontSize: 34,
                height: 1.1,
                fontFamily: 'Serif',
                fontWeight: FontWeight.w400,
                color: _darkNavy,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              "Create a new password that is different from previous ones.",
              style: TextStyle(fontSize: 15, height: 1.5, color: _textGrey),
            ),
            const SizedBox(height: 36),

            // --- New Password Field ---
            _buildPasswordField(
              label: "NEW PASSWORD",
              hintText: "Enter new password",
              controller: _newPasswordController,
              isVisible: _isNewPasswordVisible,
              onToggleVisibility: () {
                setState(() {
                  _isNewPasswordVisible = !_isNewPasswordVisible;
                });
              },
            ),
            const SizedBox(height: 24),

            // --- Confirm Password Field ---
            _buildPasswordField(
              label: "CONFIRM PASSWORD",
              hintText: "Confirm your password",
              controller: _confirmPasswordController,
              isVisible: _isConfirmPasswordVisible,
              onToggleVisibility: () {
                setState(() {
                  _isConfirmPasswordVisible = !_isConfirmPasswordVisible;
                });
              },
            ),
            const SizedBox(height: 24),

            // --- Password Requirements ---
            _buildRequirementItem("At least 8 characters long"),
            const SizedBox(height: 8),
            _buildRequirementItem("Includes a symbol or number"),
            const SizedBox(height: 40),

            // --- Reset Password Button ---
            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                onPressed: () {
                  // Add reset logic here
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: _darkNavy,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(4),
                  ),
                  elevation: 0,
                ),
                child: const Text(
                  "RESET PASSWORD",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 13,
                    letterSpacing: 1.2,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),

            // --- Back to Profile ---
            Center(
              child: TextButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                child: Text(
                  "BACK TO PROFILE",
                  style: TextStyle(
                    fontSize: 12,
                    letterSpacing: 1.0,
                    fontWeight: FontWeight.w600,
                    color: _textGrey,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  // ==========================================
  // Helper Widgets
  // ==========================================

  Widget _buildPasswordField({
    required String label,
    required String hintText,
    required TextEditingController controller,
    required bool isVisible,
    required VoidCallback onToggleVisibility,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 11,
            letterSpacing: 1.0,
            fontWeight: FontWeight.w600,
            color: _labelGrey,
          ),
        ),
        const SizedBox(height: 8),
        TextField(
          controller: controller,
          obscureText: !isVisible,
          style: TextStyle(fontSize: 15, color: _darkNavy, letterSpacing: 1.0),
          decoration: InputDecoration(
            hintText: hintText,
            hintStyle: TextStyle(
              fontSize: 15,
              color: _labelGrey,
              letterSpacing: 0,
            ),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 16,
            ),
            suffixIcon: IconButton(
              icon: Icon(
                isVisible ? Icons.visibility : Icons.visibility_outlined,
                color: Colors.grey[600],
                size: 20,
              ),
              onPressed: onToggleVisibility,
            ),
            enabledBorder: OutlineInputBorder(
              borderSide: BorderSide(color: _borderColor),
              borderRadius: BorderRadius.circular(4),
            ),
            focusedBorder: OutlineInputBorder(
              borderSide: BorderSide(color: _darkNavy),
              borderRadius: BorderRadius.circular(4),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildRequirementItem(String text) {
    return Row(
      children: [
        Icon(Icons.check, size: 14, color: _textGrey),
        const SizedBox(width: 8),
        Text(text, style: TextStyle(fontSize: 13, color: _textGrey)),
      ],
    );
  }
}
