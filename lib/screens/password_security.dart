import 'package:flutter/material.dart';

class PasswordSecurityPage extends StatefulWidget {
  const PasswordSecurityPage({super.key});

  @override
  State<PasswordSecurityPage> createState() => _PasswordSecurityPageState();
}

class _PasswordSecurityPageState extends State<PasswordSecurityPage> {
  // 🔹 Controllers
  final TextEditingController _currentCtrl = TextEditingController();
  final TextEditingController _newCtrl = TextEditingController();
  final TextEditingController _confirmCtrl = TextEditingController();

  // 🔹 Password visibility toggles
  bool _showCurrent = false;
  bool _showNew = false;
  bool _showConfirm = false;

  // 🔹 Error messages
  String? _currentError;
  String? _newError;
  String? _confirmError;

  @override
  void dispose() {
    _currentCtrl.dispose();
    _newCtrl.dispose();
    _confirmCtrl.dispose();
    super.dispose();
  }

  // ─────────────────────────────────────────
  // 🔹 VALIDATE + SUBMIT
  // ─────────────────────────────────────────
  void _onUpdatePressed() {
    setState(() {
      _currentError = null;
      _newError = null;
      _confirmError = null;

      bool hasError = false;

      // Current password check
      if (_currentCtrl.text.isEmpty) {
        _currentError = 'Please fill current password';
        hasError = true;
      }

      // New password check — min 8
      if (_newCtrl.text.isEmpty) {
        _newError = 'Please fill new password';
        hasError = true;
      } else if (_newCtrl.text.length < 8) {
        _newError = 'Password must be at least 8 characters';
        hasError = true;
      }

      // Confirm password check
      if (_confirmCtrl.text.isEmpty) {
        _confirmError = 'Please confirm new password';
        hasError = true;
      } else if (_confirmCtrl.text != _newCtrl.text) {
        _confirmError = 'Passwords do not match';
        hasError = true;
      }

      // Success
      if (!hasError) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Password updated successfully!'),
            backgroundColor: Color(0xFF4CAF50),
            duration: Duration(seconds: 2),
          ),
        );
        _currentCtrl.clear();
        _newCtrl.clear();
        _confirmCtrl.clear();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F8FA),
      body: SafeArea(
        child: Column(
          children: [
            _buildAppBar(),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 40),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // 🔹 HEADING
                    const Text(
                      'Password Security',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF0A1F33),
                      ),
                    ),
                    const SizedBox(height: 10),
                    const Text(
                      'Maintain the integrity of your administrative account with regular password updates and robust security standards.',
                      style: TextStyle(
                        fontSize: 13,
                        color: Color(0xFF7A8A9A),
                        height: 1.5,
                      ),
                    ),
                    const SizedBox(height: 24),

                    // 🔹 FORM CARD
                    Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: const Color(0xFFEEEEEE)),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // ── CURRENT PASSWORD
                          _buildLabel('CURRENT PASSWORD'),
                          const SizedBox(height: 8),
                          _buildPasswordField(
                            controller: _currentCtrl,
                            hint: '••••••••',
                            show: _showCurrent,
                            onToggle: () => setState(
                                () => _showCurrent = !_showCurrent),
                            errorText: _currentError,
                          ),

                          const SizedBox(height: 18),

                          // ── NEW PASSWORD
                          _buildLabel('NEW PASSWORD'),
                          const SizedBox(height: 8),
                          _buildPasswordField(
                            controller: _newCtrl,
                            hint: 'Min. 8 characters',
                            show: _showNew,
                            onToggle: () =>
                                setState(() => _showNew = !_showNew),
                            errorText: _newError,
                            // ✅ Live update — 8+ thay to green message
                            onChanged: (val) {
                              setState(() {
                                if (_newError != null) {
                                  _newError = null;
                                }
                              });
                            },
                          ),

                          const SizedBox(height: 10),

                          // ✅ SIMPLE HINT LINE (red if <8, green if >=8)
                          _buildPasswordHint(),

                          const SizedBox(height: 18),

                          // ── CONFIRM NEW PASSWORD
                          _buildLabel('CONFIRM NEW PASSWORD'),
                          const SizedBox(height: 8),
                          _buildPasswordField(
                            controller: _confirmCtrl,
                            hint: '••••••••',
                            show: _showConfirm,
                            onToggle: () => setState(
                                () => _showConfirm = !_showConfirm),
                            errorText: _confirmError,
                            onChanged: (val) {
                              if (_confirmError != null) {
                                setState(() {
                                  if (_confirmCtrl.text.isEmpty) {
                                    _confirmError = null;
                                  } else if (_confirmCtrl.text !=
                                      _newCtrl.text) {
                                    _confirmError =
                                        'Passwords do not match';
                                  } else {
                                    _confirmError = null;
                                  }
                                });
                              }
                            },
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 20),

                    // 🔹 UPDATE PASSWORD BUTTON
                    SizedBox(
                      width: double.infinity,
                      height: 52,
                      child: ElevatedButton.icon(
                        onPressed: _onUpdatePressed,
                        icon: const Icon(
                          Icons.verified_user_outlined,
                          color: Colors.white,
                          size: 18,
                        ),
                        label: const Text(
                          'UPDATE PASSWORD',
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 1.2,
                            color: Colors.white,
                          ),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF0A1F33),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                          elevation: 0,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: _buildBottomNav(),
    );
  }

  // ─────────────────────────────────────────
  // 🔹 SIMPLE PASSWORD HINT LINE
  // ─────────────────────────────────────────
  Widget _buildPasswordHint() {
    final len = _newCtrl.text.length;
    final isOk = len >= 8;

    return Padding(
      padding: const EdgeInsets.only(left: 4, top: 2),
      child: Row(
        children: [
          Icon(
            isOk ? Icons.check_circle_outline : Icons.info_outline,
            size: 14,
            color: isOk
                ? const Color(0xFF4CAF50)
                : const Color(0xFFE53935),
          ),
          const SizedBox(width: 6),
          Text(
            'Password must be at least 8 characters',
            style: TextStyle(
              fontSize: 11.5,
              fontWeight: FontWeight.w500,
              color: isOk
                  ? const Color(0xFF4CAF50)
                  : const Color(0xFFE53935),
            ),
          ),
        ],
      ),
    );
  }

  // ─────────────────────────────────────────
  // 🔹 APP BAR
  // ─────────────────────────────────────────
  Widget _buildAppBar() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      color: Colors.white,
      child: Row(
        children: [
          const Icon(Icons.menu, color: Color(0xFF0A1F33), size: 24),
          const SizedBox(width: 12),
          Container(
            height: 32,
            width: 32,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(6),
              child: Image.asset(
                'assets/CuteKaya_Logo.jpeg',
                fit: BoxFit.cover,
                errorBuilder: (c, e, s) => Container(
                  color: const Color(0xFF0A1F33),
                  child: const Icon(Icons.spa,
                      color: Colors.white, size: 16),
                ),
              ),
            ),
          ),
          const SizedBox(width: 10),
          const Text(
            'CuteKaya',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Color(0xFF0A1F33),
            ),
          ),
          const Spacer(),
          const Icon(Icons.notifications_none,
              color: Color(0xFF0A1F33), size: 24),
          const SizedBox(width: 14),
          const Icon(Icons.search, color: Color(0xFF0A1F33), size: 24),
        ],
      ),
    );
  }

  // ─────────────────────────────────────────
  // 🔹 LABEL
  // ─────────────────────────────────────────
  Widget _buildLabel(String text) {
    return Text(
      text,
      style: const TextStyle(
        fontSize: 10.5,
        fontWeight: FontWeight.w600,
        color: Color(0xFF7A8A9A),
        letterSpacing: 1.0,
      ),
    );
  }

  // ─────────────────────────────────────────
  // 🔹 PASSWORD FIELD
  // ─────────────────────────────────────────
  Widget _buildPasswordField({
    required TextEditingController controller,
    required String hint,
    required bool show,
    required VoidCallback onToggle,
    Function(String)? onChanged,
    String? errorText,
  }) {
    final hasError = errorText != null;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextField(
          controller: controller,
          obscureText: !show,
          onChanged: onChanged,
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: const TextStyle(
              color: Color(0xFF9EADBC),
              fontSize: 13,
            ),
            contentPadding: const EdgeInsets.symmetric(
              vertical: 16,
              horizontal: 14,
            ),
            suffixIcon: GestureDetector(
              onTap: onToggle,
              child: Icon(
                show
                    ? Icons.visibility_outlined
                    : Icons.visibility_off_outlined,
                color: const Color(0xFF7A8A9A),
                size: 20,
              ),
            ),
            filled: true,
            fillColor: hasError
                ? const Color(0xFFFEF2F2)
                : const Color(0xFFF8FAFC),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(
                color: hasError
                    ? const Color(0xFFE53935)
                    : const Color(0xFFE0E4E8),
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(
                color: hasError
                    ? const Color(0xFFE53935)
                    : const Color(0xFF0A1F33),
              ),
            ),
          ),
        ),

        // ✅ ERROR TEXT (red)
        if (hasError) ...[
          const SizedBox(height: 5),
          Padding(
            padding: const EdgeInsets.only(left: 4),
            child: Row(
              children: [
                const Icon(
                  Icons.error_outline,
                  color: Color(0xFFE53935),
                  size: 13,
                ),
                const SizedBox(width: 5),
                Text(
                  errorText,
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
      ],
    );
  }

  // ─────────────────────────────────────────
  // 🔹 BOTTOM NAV
  // ─────────────────────────────────────────
  Widget _buildBottomNav() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10),
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(top: BorderSide(color: Color(0xFFEEEEEE))),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _navItem(Icons.dashboard_outlined, 'Dashboard', false),
          _navItem(Icons.inventory_2_outlined, 'Products', false),
          _navItem(Icons.shopping_bag_outlined, 'Orders', false),
          _navItem(Icons.people_outline, 'Customers', false),
          _navItem(Icons.person, 'Profile', true),
        ],
      ),
    );
  }

  Widget _navItem(IconData icon, String label, bool active) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(
          icon,
          size: 22,
          color: active ? const Color(0xFF0A1F33) : const Color(0xFFB0BEC5),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: TextStyle(
            fontSize: 10,
            fontWeight: active ? FontWeight.bold : FontWeight.normal,
            color: active ? const Color(0xFF0A1F33) : const Color(0xFFB0BEC5),
          ),
        ),
      ],
    );
  }
}