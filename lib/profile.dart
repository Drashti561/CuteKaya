import 'package:flutter/material.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  // Controllers for the text fields (pre-filled with sample data from the image)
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

  // Custom Colors
  final Color _darkNavy = const Color(0xFF131D31);
  final Color _textGrey = const Color(0xFF6B7280);
  final Color _labelGrey = const Color(0xFF9CA3AF);
  final Color _dividerColor = const Color(0xFFE5E7EB);

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _mobileController.dispose();
    _dobController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24.0),
        child: Column(
          children: [
            const SizedBox(height: 20),

            // --- Profile Image Section ---
            Center(
              child: Stack(
                children: [
                  Container(
                    width: 110,
                    height: 110,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(24), // Rounded square
                      image: const DecorationImage(
                        // Placeholder image. Replace with your asset or network image
                        image: NetworkImage(
                          'https://images.unsplash.com/photo-1573496359142-b8d87734a5a2?auto=format&fit=crop&q=80&w=200',
                        ),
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
              "Sojitra Krishna",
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
            _buildTextField(label: "FULL NAME", controller: _nameController),
            _buildTextField(
              label: "EMAIL ADDRESS",
              controller: _emailController,
              keyboardType: TextInputType.emailAddress,
            ),
            _buildTextField(
              label: "MOBILE NUMBER",
              controller: _mobileController,
              keyboardType: TextInputType.phone,
            ),
            _buildTextField(
              label: "DATE OF BIRTH",
              controller: _dobController,
              keyboardType: TextInputType.datetime,
            ),

            const SizedBox(height: 30),

            // --- Cancel Changes ---
            TextButton(
              onPressed: () {
                // Logic to reset fields
              },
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

            // --- Update Profile Button ---
            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: _darkNavy,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(4),
                  ),
                  elevation: 0,
                ),
                child: const Text(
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

            // --- Change Password Button ---
            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: _darkNavy,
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

            // --- Log Out Section ---
            InkWell(
              onTap: () {
                // Log out logic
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
                        color: const Color(0xFFFDF2F2), // Light red background
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: const Icon(
                        Icons.logout,
                        color: Color(0xFFC53030), // Red color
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
    );
  }

  // Helper widget to build the consistent text fields
  Widget _buildTextField({
    required String label,
    required TextEditingController controller,
    TextInputType keyboardType = TextInputType.text,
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
        TextField(
          controller: controller,
          keyboardType: keyboardType,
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
          ),
        ),
      ],
    );
  }
}
