import 'package:flutter/material.dart';

class ResetPasswordScreen extends StatefulWidget {
  const ResetPasswordScreen({super.key});

  @override
  State<ResetPasswordScreen> createState() => _ResetPasswordScreenState();
}

class _ResetPasswordScreenState extends State<ResetPasswordScreen> {
  final _formKey = GlobalKey<FormState>();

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
  final Color _errorRed = const Color(0xFFD32F2F);

  @override
  void dispose() {
    _newPasswordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  // ==========================================
  // ✅ VALIDATORS
  // ==========================================
  String? _validateNewPassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter a new password';
    }
    if (value.length < 8) {
      return 'Password must be at least 8 characters';
    }
    if (!RegExp(r'[0-9!@#\$&*~%^()_\-+=]').hasMatch(value)) {
      return 'Password must include a symbol or number';
    }
    return null;
  }

  String? _validateConfirmPassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please confirm your password';
    }
    if (value != _newPasswordController.text) {
      return 'Passwords do not match';
    }
    return null;
  }

  // ==========================================
  // ✅ RESET PASSWORD
  // ==========================================
  void _resetPassword() {
    if (_formKey.currentState!.validate()) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Password reset successfully!'),
          duration: Duration(seconds: 2),
        ),
      );
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      // ================= APP BAR =================
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        scrolledUnderElevation: 0,
        surfaceTintColor: Colors.transparent,
        automaticallyImplyLeading: false,
        titleSpacing: 0,
        title: Row(
          children: [
            const SizedBox(width: 16),
            Image.asset(
              'assets/images/logo.png',
              height: 34,
              fit: BoxFit.contain,
              errorBuilder: (context, error, stackTrace) =>
                  const Icon(Icons.spa, color: Color(0xFF1B233D), size: 28),
            ),
            const Expanded(
              child: Center(
                child: Text(
                  'CuteKaya',
                  style: TextStyle(
                    color: Color(0xFF1B233D),
                    fontWeight: FontWeight.w400,
                    fontSize: 24,
                    fontFamily: 'Serif',
                    letterSpacing: 0.3,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 50),
          ],
        ),
      ),

      // ================= BODY =================
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0),
            child: Form(
              key: _formKey,
              autovalidateMode: AutovalidateMode.onUserInteraction,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 40),

                  // ============ HEADER ============
                  Center(
                    child: Text(
                      "Reset Password",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 36,
                        height: 1.1,
                        fontFamily: 'Serif',
                        fontWeight: FontWeight.w400,
                        color: _darkNavy,
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Center(
                    child: Text(
                      "Create a new password that is different\nfrom previous ones.",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 15,
                        height: 1.5,
                        color: _textGrey,
                      ),
                    ),
                  ),
                  const SizedBox(height: 40),

                  // ============ NEW PASSWORD ============
                  _buildPasswordField(
                    label: "NEW PASSWORD",
                    hintText: "Enter new password",
                    controller: _newPasswordController,
                    isVisible: _isNewPasswordVisible,
                    validator: _validateNewPassword,
                    onToggleVisibility: () {
                      setState(() {
                        _isNewPasswordVisible = !_isNewPasswordVisible;
                      });
                    },
                  ),
                  const SizedBox(height: 28),

                  // ============ CONFIRM PASSWORD ============
                  _buildPasswordField(
                    label: "CONFIRM PASSWORD",
                    hintText: "Confirm your password",
                    controller: _confirmPasswordController,
                    isVisible: _isConfirmPasswordVisible,
                    validator: _validateConfirmPassword,
                    onToggleVisibility: () {
                      setState(() {
                        _isConfirmPasswordVisible = !_isConfirmPasswordVisible;
                      });
                    },
                  ),
                  const SizedBox(height: 28),

                  // ============ REQUIREMENTS BOX ============
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 14,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF4F6FC),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildRequirementItem("At least 8 characters long"),
                        const SizedBox(height: 8),
                        _buildRequirementItem("Includes a symbol or number"),
                      ],
                    ),
                  ),
                  const SizedBox(height: 40),

                  // ============ RESET BUTTON ============
                  SizedBox(
                    width: double.infinity,
                    height: 55,
                    child: ElevatedButton(
                      onPressed: _resetPassword,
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
                          letterSpacing: 1.5,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 22),

                  // ============ BACK TO PROFILE ============
                  Center(
                    child: GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.arrow_back, size: 16, color: _darkNavy),
                          const SizedBox(width: 6),
                          Text(
                            "BACK TO PROFILE",
                            style: TextStyle(
                              fontSize: 13,
                              letterSpacing: 1.2,
                              fontWeight: FontWeight.w600,
                              color: _darkNavy,
                              decoration: TextDecoration.underline,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 40),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  // ==========================================
  // Password Field
  // ==========================================
  Widget _buildPasswordField({
    required String label,
    required String hintText,
    required TextEditingController controller,
    required bool isVisible,
    required String? Function(String?) validator,
    required VoidCallback onToggleVisibility,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 11,
            letterSpacing: 1.2,
            fontWeight: FontWeight.w700,
            color: _labelGrey,
          ),
        ),
        const SizedBox(height: 8),
        TextFormField(
          controller: controller,
          obscureText: !isVisible,
          validator: validator,
          style: TextStyle(fontSize: 15, color: _darkNavy, letterSpacing: 1.0),
          decoration: InputDecoration(
            hintText: hintText,
            hintStyle: TextStyle(
              fontSize: 15,
              color: _labelGrey,
              letterSpacing: 0,
            ),
            isDense: true,
            contentPadding: const EdgeInsets.only(top: 10, bottom: 10),
            suffixIcon: IconButton(
              icon: Icon(
                isVisible
                    ? Icons.visibility_outlined
                    : Icons.visibility_off_outlined,
                color: Colors.grey[700],
                size: 22,
              ),
              onPressed: onToggleVisibility,
            ),
            enabledBorder: UnderlineInputBorder(
              borderSide: BorderSide(color: _borderColor, width: 1.0),
            ),
            focusedBorder: UnderlineInputBorder(
              borderSide: BorderSide(color: _darkNavy, width: 1.5),
            ),
            errorBorder: UnderlineInputBorder(
              borderSide: BorderSide(color: _errorRed, width: 1.2),
            ),
            focusedErrorBorder: UnderlineInputBorder(
              borderSide: BorderSide(color: _errorRed, width: 1.5),
            ),
            errorStyle: TextStyle(fontSize: 11, color: _errorRed),
          ),
        ),
      ],
    );
  }

  Widget _buildRequirementItem(String text) {
    return Row(
      children: [
        Icon(Icons.check_circle_outline, size: 16, color: _darkNavy),
        const SizedBox(width: 8),
        Text(text, style: TextStyle(fontSize: 13, color: _darkNavy)),
      ],
    );
  }
}
