import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'login.dart';
import 'Screens/reset_password_screen.dart';
import 'services/profile_api.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _mobileController = TextEditingController();
  final TextEditingController _dobController = TextEditingController();

  String originalName = '';
  String originalEmail = '';
  String originalMobile = '';
  String originalDob = '';

  String profileImagePath = '';
  String membershipSince = '';

  File? selectedImage;

  int? userId;

  bool isLoading = true;
  bool isUpdating = false;
  bool isUploadingImage = false;

  final Color navy = const Color(0xFF17233D);
  final Color grey = const Color(0xFF7C8492);
  final Color background = const Color(0xFFF7F7FA);

  @override
  void initState() {
    super.initState();
    _loadProfile();
  }

  // LOAD PROFILE FROM DATABASE
  Future<void> _loadProfile() async {
    setState(() => isLoading = true);

    try {
      final prefs = await SharedPreferences.getInstance();
      userId = prefs.getInt('user_id');

      if (userId == null) {
        if (!mounted) return;

        setState(() => isLoading = false);

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('User not found. Please login again.')),
        );
        return;
      }

      final result = await ProfileApi.getProfile(userId!);

      if (!mounted) return;

      if (result['success'] == true) {
        final profile = result['profile'];

        _nameController.text = profile['full_name']?.toString() ?? '';
        _emailController.text = profile['email']?.toString() ?? '';

        // MOBILE: Remove country code and keep only 10 digits
        String mobile = profile['mobile']?.toString() ?? '';
        mobile = mobile.replaceAll(RegExp(r'\D'), '');

        if (mobile.startsWith('91') && mobile.length == 12) {
          mobile = mobile.substring(2);
        }

        _mobileController.text = mobile;

        _dobController.text = _convertDobToDisplay(
          profile['dob']?.toString() ?? '',
        );

        profileImagePath = profile['profile_image']?.toString() ?? '';
        membershipSince = profile['membership_since']?.toString() ?? '';

        selectedImage = null;

        _saveOriginalValues();

        setState(() => isLoading = false);
      } else {
        setState(() => isLoading = false);

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(result['message'] ?? 'Profile load failed')),
        );
      }
    } catch (e) {
      if (!mounted) return;

      setState(() => isLoading = false);

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Unable to load profile')));
    }
  }

  // SAVE ORIGINAL DATA
  void _saveOriginalValues() {
    originalName = _nameController.text;
    originalEmail = _emailController.text;
    originalMobile = _mobileController.text;
    originalDob = _dobController.text;
  }

  // DATABASE DATE TO DISPLAY DATE
  String _convertDobToDisplay(String dob) {
    if (dob.isEmpty || dob == 'null') return '';

    try {
      final date = DateTime.parse(dob);

      return '${date.day.toString().padLeft(2, '0')}/'
          '${date.month.toString().padLeft(2, '0')}/'
          '${date.year}';
    } catch (e) {
      return dob;
    }
  }

  // DISPLAY DATE TO DATABASE DATE
  String _convertDobToDatabase(String dob) {
    if (dob.isEmpty) return '';

    final parts = dob.split('/');

    if (parts.length != 3) return '';

    final day = parts[0].padLeft(2, '0');
    final month = parts[1].padLeft(2, '0');
    final year = parts[2];

    return '$year-$month-$day';
  }

  // DATE PICKER
  Future<void> _selectDob() async {
    DateTime initialDate = DateTime(2000, 1, 1);

    if (_dobController.text.isNotEmpty) {
      try {
        final parts = _dobController.text.split('/');

        initialDate = DateTime(
          int.parse(parts[2]),
          int.parse(parts[1]),
          int.parse(parts[0]),
        );

        if (initialDate.isAfter(DateTime.now())) {
          initialDate = DateTime.now();
        }
      } catch (_) {}
    }

    final picked = await showDatePicker(
      context: context,
      initialDate: initialDate,
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
      helpText: 'SELECT DATE OF BIRTH',
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.light(
              primary: navy,
              onPrimary: Colors.white,
              onSurface: navy,
            ),
          ),
          child: child!,
        );
      },
    );

    if (picked != null && mounted) {
      setState(() {
        _dobController.text =
            '${picked.day.toString().padLeft(2, '0')}/'
            '${picked.month.toString().padLeft(2, '0')}/'
            '${picked.year}';
      });
    }
  }

  // SELECT PHOTO FROM DEVICE
  Future<void> _pickProfileImage() async {
    try {
      final picker = ImagePicker();

      final picked = await picker.pickImage(
        source: ImageSource.gallery,
        imageQuality: 80,
        maxWidth: 1200,
      );

      if (picked == null) return;

      final image = File(picked.path);

      setState(() {
        selectedImage = image;
      });

      await _uploadProfileImage(image);
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Unable to select photo')));
    }
  }

  // UPLOAD PHOTO TO SERVER
  Future<void> _uploadProfileImage(File image) async {
    if (userId == null) return;

    setState(() => isUploadingImage = true);

    final result = await ProfileApi.uploadProfileImage(
      userId: userId!,
      image: image,
    );

    if (!mounted) return;

    setState(() => isUploadingImage = false);

    if (result['success'] == true) {
      profileImagePath = result['image_path']?.toString() ?? '';

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Profile photo updated successfully')),
      );
    } else {
      setState(() => selectedImage = null);

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(result['message'] ?? 'Photo upload failed')),
      );
    }
  }

  // PROFILE IMAGE URL
  String get imageUrl {
    if (profileImagePath.isEmpty) return '';

    if (profileImagePath.startsWith('http')) {
      return profileImagePath;
    }

    return '${ProfileApi.baseUrl}$profileImagePath';
  }

  // MEMBER SINCE FROM DATABASE
  String _formatMemberSince(String value) {
    if (value.isEmpty || value == 'null') {
      return 'PREMIUM MEMBER';
    }

    try {
      final date = DateTime.parse(value);
      return 'PREMIUM MEMBER SINCE ${date.year}';
    } catch (_) {
      return 'PREMIUM MEMBER SINCE $value';
    }
  }

  // UPDATE PROFILE
  Future<void> _updateProfile() async {
    if (userId == null) return;

    final name = _nameController.text.trim();
    final email = _emailController.text.trim();
    final mobile = _mobileController.text.trim();

    // NAME VALIDATION - ONLY LETTERS AND SPACES
    if (name.isEmpty || !RegExp(r'^[a-zA-Z ]+$').hasMatch(name)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Name can contain only letters and spaces'),
        ),
      );
      return;
    }

    // EMAIL VALIDATION
    if (email.isEmpty || !RegExp(r'^[\w\.-]+@[\w\.-]+\.\w+$').hasMatch(email)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter a valid email address')),
      );
      return;
    }

    // MOBILE VALIDATION - EXACTLY 10 DIGITS
    if (!RegExp(r'^\d{10}$').hasMatch(mobile)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Mobile number must contain exactly 10 digits'),
        ),
      );
      return;
    }

    setState(() => isUpdating = true);

    final result = await ProfileApi.updateProfile(
      id: userId!,
      fullName: name,
      email: email,
      mobile: mobile,
      dateOfBirth: _convertDobToDatabase(_dobController.text.trim()),
    );

    if (!mounted) return;

    setState(() => isUpdating = false);

    if (result['success'] == true) {
      _saveOriginalValues();

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Profile updated successfully')),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(result['message'] ?? 'Update failed')),
      );
    }
  }

  // CANCEL CHANGES
  void _cancelChanges() {
    setState(() {
      _nameController.text = originalName;
      _emailController.text = originalEmail;
      _mobileController.text = originalMobile;
      _dobController.text = originalDob;
    });

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Changes cancelled')));
  }

  // CHANGE PASSWORD
  void _changePassword() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) =>
            ResetPasswordScreen(email: _emailController.text.trim()),
      ),
    );
  }

  // LOGOUT
  void _logout() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Log Out'),
        content: const Text('Are you sure you want to log out?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () async {
              Navigator.pop(context);

              final prefs = await SharedPreferences.getInstance();
              await prefs.remove('user_id');

              if (!mounted) return;

              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (context) => const LoginScreen()),
                (route) => false,
              );
            },
            child: const Text('Log Out'),
          ),
        ],
      ),
    );
  }

  // TEXT FIELD
  Widget _buildTextField(
    String label,
    TextEditingController controller, {
    bool readOnly = false,
    TextInputType keyboardType = TextInputType.text,
    VoidCallback? onTap,
    List<TextInputFormatter>? inputFormatters,
    String? prefixText,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 11,
            letterSpacing: 1.5,
            color: grey,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 8),
        TextFormField(
          controller: controller,
          readOnly: readOnly,
          onTap: onTap,
          keyboardType: keyboardType,
          inputFormatters: inputFormatters,
          style: TextStyle(
            fontSize: 15,
            color: navy,
            fontWeight: FontWeight.w500,
          ),
          decoration: InputDecoration(
            prefixText: prefixText,
            prefixStyle: TextStyle(
              color: navy,
              fontSize: 15,
              fontWeight: FontWeight.w600,
            ),
            suffixIcon: readOnly
                ? Icon(Icons.calendar_month_outlined, color: navy)
                : null,
            contentPadding: const EdgeInsets.symmetric(vertical: 10),
            border: UnderlineInputBorder(
              borderSide: BorderSide(color: grey.withOpacity(0.3)),
            ),
            enabledBorder: UnderlineInputBorder(
              borderSide: BorderSide(color: grey.withOpacity(0.3)),
            ),
            focusedBorder: UnderlineInputBorder(
              borderSide: BorderSide(color: navy, width: 1.5),
            ),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: background,
      body: SafeArea(
        child: isLoading
            ? Center(child: CircularProgressIndicator(color: navy))
            : SingleChildScrollView(
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 20,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    // PROFILE IMAGE
                    Stack(
                      children: [
                        Container(
                          width: 110,
                          height: 110,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(24),
                            color: Colors.grey.shade200,
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(24),
                            child: selectedImage != null
                                ? Image.file(selectedImage!, fit: BoxFit.cover)
                                : imageUrl.isNotEmpty
                                ? Image.network(
                                    imageUrl,
                                    fit: BoxFit.cover,
                                    errorBuilder: (_, __, ___) => Image.asset(
                                      'assets/images/profile.jpg',
                                      fit: BoxFit.cover,
                                    ),
                                  )
                                : Image.asset(
                                    'assets/images/profile.jpg',
                                    fit: BoxFit.cover,
                                  ),
                          ),
                        ),
                        Positioned(
                          right: 0,
                          bottom: 0,
                          child: InkWell(
                            onTap: isUploadingImage ? null : _pickProfileImage,
                            child: Container(
                              padding: const EdgeInsets.all(7),
                              decoration: BoxDecoration(
                                color: navy,
                                shape: BoxShape.circle,
                              ),
                              child: isUploadingImage
                                  ? const SizedBox(
                                      width: 16,
                                      height: 16,
                                      child: CircularProgressIndicator(
                                        color: Colors.white,
                                        strokeWidth: 2,
                                      ),
                                    )
                                  : const Icon(
                                      Icons.camera_alt,
                                      color: Colors.white,
                                      size: 16,
                                    ),
                            ),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 18),

                    // PROFILE NAME
                    Text(
                      _nameController.text,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 28,
                        fontFamily: 'serif',
                        color: navy,
                        fontWeight: FontWeight.w500,
                      ),
                    ),

                    const SizedBox(height: 6),

                    Text(
                      _formatMemberSince(membershipSince),
                      style: TextStyle(
                        fontSize: 10,
                        letterSpacing: 2,
                        color: grey,
                      ),
                    ),

                    const SizedBox(height: 35),

                    // FULL NAME
                    _buildTextField(
                      'FULL NAME',
                      _nameController,
                      inputFormatters: [
                        FilteringTextInputFormatter.allow(RegExp(r'[a-zA-Z ]')),
                      ],
                    ),

                    const SizedBox(height: 22),

                    // EMAIL
                    _buildTextField(
                      'EMAIL ADDRESS',
                      _emailController,
                      keyboardType: TextInputType.emailAddress,
                    ),

                    const SizedBox(height: 22),

                    // MOBILE NUMBER
                    _buildTextField(
                      'MOBILE NUMBER',
                      _mobileController,
                      keyboardType: TextInputType.phone,
                      prefixText: '+91 ',
                      inputFormatters: [
                        FilteringTextInputFormatter.digitsOnly,
                        LengthLimitingTextInputFormatter(10),
                      ],
                    ),

                    const SizedBox(height: 22),

                    // DOB CALENDAR
                    _buildTextField(
                      'DATE OF BIRTH',
                      _dobController,
                      readOnly: true,
                      onTap: _selectDob,
                    ),

                    const SizedBox(height: 35),

                    // CANCEL CHANGES
                    SizedBox(
                      width: double.infinity,
                      height: 48,
                      child: OutlinedButton(
                        onPressed: _cancelChanges,
                        style: OutlinedButton.styleFrom(
                          side: BorderSide(color: navy),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        child: Text(
                          'CANCEL CHANGES',
                          style: TextStyle(
                            color: navy,
                            letterSpacing: 1.2,
                            fontSize: 12,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 12),

                    // UPDATE PROFILE
                    SizedBox(
                      width: double.infinity,
                      height: 48,
                      child: ElevatedButton(
                        onPressed: isUpdating ? null : _updateProfile,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: navy,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        child: isUpdating
                            ? const SizedBox(
                                width: 20,
                                height: 20,
                                child: CircularProgressIndicator(
                                  color: Colors.white,
                                  strokeWidth: 2,
                                ),
                              )
                            : const Text(
                                'UPDATE PROFILE',
                                style: TextStyle(
                                  letterSpacing: 1.2,
                                  fontSize: 12,
                                ),
                              ),
                      ),
                    ),

                    const SizedBox(height: 22),

                    // CHANGE PASSWORD
                    TextButton(
                      onPressed: _changePassword,
                      child: Text(
                        'CHANGE PASSWORD',
                        style: TextStyle(
                          color: navy,
                          letterSpacing: 1.2,
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),

                    // LOG OUT
                    TextButton(
                      onPressed: _logout,
                      child: const Text(
                        'LOG OUT',
                        style: TextStyle(
                          color: Colors.redAccent,
                          letterSpacing: 1.2,
                          fontSize: 12,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
      ),
    );
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _mobileController.dispose();
    _dobController.dispose();
    super.dispose();
  }
}
