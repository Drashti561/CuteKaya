import 'package:flutter/material.dart';
import 'login.dart';
import 'reset_password_screen.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  // Controllers
  final TextEditingController _nameController = TextEditingController(
    text: "Sojitra Krishna",
  );
  final TextEditingController _emailController = TextEditingController(
    text: "ksojitra56@gmail.com",
  );
  final TextEditingController _mobileController = TextEditingController(
    text: "+91 1234567890",
  );
  final TextEditingController _dobController = TextEditingController(
    text: "12/07/2007",
  );

  // Store original values for "Cancel Changes"
  late String _originalName;
  late String _originalEmail;
  late String _originalMobile;
  late String _originalDob;

  // Loading state
  bool _isLoading = false;

  // Form key
  final _formKey = GlobalKey<FormState>();

  // Colors
  final Color _darkNavy = const Color(0xFF131D31);
  final Color _textGrey = const Color(0xFF6B7280);
  final Color _labelGrey = const Color(0xFF9CA3AF);
  final Color _dividerColor = const Color(0xFFE5E7EB);

  @override
  void initState() {
    super.initState();
    _originalName = _nameController.text;
    _originalEmail = _emailController.text;
    _originalMobile = _mobileController.text;
    _originalDob = _dobController.text;
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _mobileController.dispose();
    _dobController.dispose();
    super.dispose();
  }

  // ✅ Update Profile
  Future<void> _updateProfile() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);

    // TODO: Replace with real API / Firebase / DB
    await Future.delayed(const Duration(seconds: 2));

    _originalName = _nameController.text.trim();
    _originalEmail = _emailController.text.trim();
    _originalMobile = _mobileController.text.trim();
    _originalDob = _dobController.text.trim();

    if (!mounted) return;
    setState(() => _isLoading = false);

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Profile updated successfully ✅"),
        backgroundColor: Color(0xFF131D31),
        duration: Duration(seconds: 2),
      ),
    );
  }

  // ✅ Cancel Changes
  void _cancelChanges() {
    _nameController.text = _originalName;
    _emailController.text = _originalEmail;
    _mobileController.text = _originalMobile;
    _dobController.text = _originalDob;
    setState(() {}); // refresh header name

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Changes discarded"),
        duration: Duration(seconds: 1),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Form(
        key: _formKey,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            children: [
              const SizedBox(height: 20),

              // --- Profile Image (FIXED) ---
              Center(
                child: Stack(
                  children: [
                    Container(
                      width: 110,
                      height: 110,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(24),
                        image: const DecorationImage(
                          image: AssetImage('assets/images/profile.jpg'),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    Positioned(
                      bottom: 0,
                      right: 0,
                      child: Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: _darkNavy,
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(color: Colors.white, width: 2),
                        ),
                        child: const Icon(
                          Icons.camera_alt_outlined,
                          color: Colors.white,
                          size: 16,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              // --- Name & Membership ---
              Text(
                _nameController.text,
                style: TextStyle(
                  fontSize: 28,
                  fontFamily: 'Serif',
                  fontWeight: FontWeight.w400,
                  color: _darkNavy,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                "PREMIUM MEMBER SINCE 2025",
                style: TextStyle(
                  fontSize: 11,
                  letterSpacing: 1.2,
                  fontWeight: FontWeight.w500,
                  color: _labelGrey,
                ),
              ),
              const SizedBox(height: 40),

              // --- Form Fields ---
              _buildTextField(
                label: "FULL NAME",
                controller: _nameController,
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return "Please enter your full name";
                  }
                  if (value.trim().length < 3) {
                    return "Name must be at least 3 characters";
                  }
                  return null;
                },
              ),
              _buildTextField(
                label: "EMAIL ADDRESS",
                controller: _emailController,
                keyboardType: TextInputType.emailAddress,
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return "Please enter your email";
                  }
                  final emailRegex = RegExp(r'^[\w\.\-]+@[\w\-]+\.[\w\.\-]+$');
                  if (!emailRegex.hasMatch(value.trim())) {
                    return "Please enter a valid email";
                  }
                  return null;
                },
              ),
              _buildTextField(
                label: "MOBILE NUMBER",
                controller: _mobileController,
                keyboardType: TextInputType.phone,
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return "Please enter your mobile number";
                  }
                  final digits = value.replaceAll(RegExp(r'\D'), '');
                  if (digits.length < 10) {
                    return "Please enter a valid mobile number";
                  }
                  return null;
                },
              ),
              _buildTextField(
                label: "DATE OF BIRTH",
                controller: _dobController,
                keyboardType: TextInputType.datetime,
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return "Please enter your date of birth";
                  }
                  return null;
                },
              ),

              const SizedBox(height: 30),

              // --- Cancel Changes ---
              TextButton(
                onPressed: _isLoading ? null : _cancelChanges,
                child: Text(
                  "Cancel Changes",
                  style: TextStyle(
                    fontSize: 15,
                    color: _textGrey,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ),

              const SizedBox(height: 10),

              // --- Update Profile ---
              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  onPressed: _isLoading ? null : _updateProfile,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: _darkNavy,
                    disabledBackgroundColor: _darkNavy.withOpacity(0.6),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(4),
                    ),
                    elevation: 0,
                  ),
                  child: _isLoading
                      ? const SizedBox(
                          width: 22,
                          height: 22,
                          child: CircularProgressIndicator(
                            strokeWidth: 2.5,
                            valueColor: AlwaysStoppedAnimation<Color>(
                              Colors.white,
                            ),
                          ),
                        )
                      : const Text(
                          "Update Profile",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                ),
              ),
              const SizedBox(height: 16),

              // --- Change Password ---
              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  onPressed: _isLoading
                      ? null
                      : () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const ResetPasswordScreen(),
                            ),
                          );
                        },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: _darkNavy,
                    disabledBackgroundColor: _darkNavy.withOpacity(0.6),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(4),
                    ),
                    elevation: 0,
                  ),
                  child: const Text(
                    "Change Password",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 40),

              // --- Log Out ---
              InkWell(
                onTap: _isLoading
                    ? null
                    : () {
                        Navigator.pushAndRemoveUntil(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const LoginScreen(),
                          ),
                          (route) => false,
                        );
                      },
                borderRadius: BorderRadius.circular(12),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16.0,
                    vertical: 8.0,
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: const Color(0xFFFDF2F2),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: const Icon(
                          Icons.logout,
                          color: Color(0xFFC53030),
                          size: 20,
                        ),
                      ),
                      const SizedBox(width: 12),
                      const Text(
                        "Log Out",
                        style: TextStyle(
                          fontSize: 16,
                          color: Color(0xFFC53030),
                          fontWeight: FontWeight.w500,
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
    );
  }

  // ✅ FIXED: Use TextFormField so Form validation works properly
  Widget _buildTextField({
    required String label,
    required TextEditingController controller,
    TextInputType keyboardType = TextInputType.text,
    String? Function(String?)? validator,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 16),
        Text(
          label,
          style: TextStyle(
            fontSize: 11,
            letterSpacing: 1.0,
            fontWeight: FontWeight.w600,
            color: _labelGrey,
          ),
        ),
        TextFormField(
          controller: controller,
          keyboardType: keyboardType,
          validator: validator,
          style: TextStyle(
            fontSize: 17,
            color: _darkNavy,
            fontWeight: FontWeight.w400,
          ),
          decoration: InputDecoration(
            isDense: true,
            contentPadding: const EdgeInsets.symmetric(vertical: 12),
            enabledBorder: UnderlineInputBorder(
              borderSide: BorderSide(color: _dividerColor),
            ),
            focusedBorder: UnderlineInputBorder(
              borderSide: BorderSide(color: _darkNavy),
            ),
            errorBorder: const UnderlineInputBorder(
              borderSide: BorderSide(color: Color(0xFFC53030)),
            ),
            focusedErrorBorder: const UnderlineInputBorder(
              borderSide: BorderSide(color: Color(0xFFC53030), width: 1.5),
            ),
            errorStyle: const TextStyle(fontSize: 11, color: Color(0xFFC53030)),
          ),
          onChanged: label == "FULL NAME" ? (value) => setState(() {}) : null,
        ),
      ],
    );
  }
}
