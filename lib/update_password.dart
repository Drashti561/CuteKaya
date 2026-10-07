import 'package:flutter/material.dart';

class UpdatePasswordScreen extends StatefulWidget {
  const UpdatePasswordScreen({super.key});

  @override
  State<UpdatePasswordScreen> createState() => _UpdatePasswordScreenState();
}

class _UpdatePasswordScreenState extends State<UpdatePasswordScreen> {
  // Controllers
  final TextEditingController _currentPasswordController =
      TextEditingController();
  final TextEditingController _newPasswordController = TextEditingController();
  final TextEditingController _confirmPasswordController =
      TextEditingController();

  // Visibility state for password fields
  bool _isCurrentPassVisible = false;
  bool _isNewPassVisible = false;
  bool _isConfirmPassVisible = false;

  // Password strength state (0 to 4)
  int _passwordStrength = 2; // Default to 'MODERATE' (2 bars) as per image

  // Custom Colors
  final Color _darkNavy = const Color(0xFF131D31);
  final Color _textGrey = const Color(0xFF6B7280);
  final Color _labelGrey = const Color(0xFF9CA3AF);
  final Color _borderColor = const Color(0xFFE5E7EB);
  final Color _strengthActiveColor = const Color(0xFF5B7B47); // Olive green
  final Color _strengthInactiveColor = const Color(0xFFE5E7EB);

  @override
  void dispose() {
    _currentPasswordController.dispose();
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
              "Password Security",
              style: TextStyle(
                fontSize: 34,
                height: 1.1,
                fontFamily: 'Serif',
                fontWeight: FontWeight.w400,
                color: _darkNavy,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              "Maintain the integrity of your administrative account with regular password updates and robust security standards.",
              style: TextStyle(fontSize: 15, height: 1.5, color: _textGrey),
            ),
            const SizedBox(height: 30),

            // --- Main Form Container ---
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24.0),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: _borderColor, width: 1.0),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Current Password
                  _buildPasswordField(
                    label: "CURRENT PASSWORD",
                    controller: _currentPasswordController,
                    isVisible: _isCurrentPassVisible,
                    onToggleVisibility: () {
                      setState(
                        () => _isCurrentPassVisible = !_isCurrentPassVisible,
                      );
                    },
                  ),
                  const SizedBox(height: 24),

                  // New Password
                  _buildPasswordField(
                    label: "NEW PASSWORD",
                    hintText: "Min. 12 characters",
                    controller: _newPasswordController,
                    isVisible: _isNewPassVisible,
                    onToggleVisibility: () {
                      setState(() => _isNewPassVisible = !_isNewPassVisible);
                    },
                  ),

                  // Password Strength Indicator
                  const SizedBox(height: 12),
                  _buildStrengthIndicator(),
                  const SizedBox(height: 6),
                  Text(
                    "PASSWORD STRENGTH: MODERATE",
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w500,
                      letterSpacing: 0.5,
                      color: _textGrey,
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Confirm New Password
                  _buildPasswordField(
                    label: "CONFIRM NEW PASSWORD",
                    controller: _confirmPasswordController,
                    isVisible: _isConfirmPassVisible,
                    onToggleVisibility: () {
                      setState(
                        () => _isConfirmPassVisible = !_isConfirmPassVisible,
                      );
                    },
                  ),
                  const SizedBox(height: 32),

                  // Update Button
                  SizedBox(
                    width: double.infinity,
                    height: 55,
                    child: ElevatedButton(
                      onPressed: () {
                        // Handle update logic
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: _darkNavy,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(4),
                        ),
                        elevation: 0,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(
                            Icons.verified_user_outlined, // Shield with check
                            color: Colors.white,
                            size: 20,
                          ),
                          const SizedBox(width: 10),
                          const Text(
                            "UPDATE PASSWORD",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 13,
                              letterSpacing: 1.0,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  // --- Helper Widgets ---

  Widget _buildPasswordField({
    required String label,
    String? hintText,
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
            color: _darkNavy.withOpacity(0.7),
          ),
        ),
        const SizedBox(height: 8),
        TextField(
          controller: controller,
          obscureText: !isVisible,
          style: TextStyle(fontSize: 15, color: _darkNavy, letterSpacing: 1.5),
          decoration: InputDecoration(
            hintText: hintText,
            hintStyle: TextStyle(
              fontSize: 15,
              color: _labelGrey,
              letterSpacing: 0, // No letter spacing for placeholder
            ),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 16,
            ),
            suffixIcon: IconButton(
              icon: Icon(
                isVisible
                    ? Icons.visibility_outlined
                    : Icons.visibility_outlined,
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

  Widget _buildStrengthIndicator() {
    return Row(
      children: List.generate(4, (index) {
        // If the bar index is less than the current strength, color it active
        bool isActive = index < _passwordStrength;
        return Expanded(
          child: Container(
            height: 4,
            margin: EdgeInsets.only(
              right: index == 3 ? 0 : 8,
            ), // Spacing between bars
            decoration: BoxDecoration(
              color: isActive ? _strengthActiveColor : _strengthInactiveColor,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
        );
      }),
    );
  }
}
