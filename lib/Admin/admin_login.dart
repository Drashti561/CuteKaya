
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import 'dashboard.dart';

class AdminLogin extends StatefulWidget {
  const AdminLogin({super.key});

  @override
  State<AdminLogin> createState() => _AdminLoginState();
}

class _AdminLoginState extends State<AdminLogin> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  bool _isLoading = false;
  bool _obscurePassword = true;

  static const String apiUrl =
      'http://10.223.145.201/cashfree_api/admin_login.php';

  // ================= ADMIN LOGIN =================

  Future<void> _loginAdmin() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);

    try {
      final response = await http.post(
        Uri.parse(apiUrl),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'email': _emailController.text.trim(),
          'password': _passwordController.text,
        }),
      );

      debugPrint('ADMIN STATUS: ${response.statusCode}');
      debugPrint('ADMIN RESPONSE: ${response.body}');

      if (!mounted) return;

      dynamic data;

      // SAFE JSON PARSING
      try {
        data = jsonDecode(response.body.trim());
      } catch (e) {
        debugPrint('JSON ERROR: $e');
        debugPrint('RAW RESPONSE: ${response.body}');
        _showMessage('Invalid server response. Check PHP API.');
        return;
      }

      if (data is! Map<String, dynamic>) {
        _showMessage('Invalid response format from server');
        return;
      }

      // LOGIN SUCCESS
      if (response.statusCode == 200 && data['success'] == true) {
        final adminData = data['admin'];

        if (adminData is! Map) {
          _showMessage('Invalid admin data from server');
          return;
        }

        final int? adminId = int.tryParse(
          adminData['admin_id']?.toString() ?? '',
        );

        if (adminId == null || adminId <= 0) {
          _showMessage('Admin ID missing in login response');
          return;
        }

        final adminName =
            adminData['admin_name']?.toString() ?? '';

        final adminEmail =
            adminData['email']?.toString() ?? _emailController.text.trim();

        // SAVE ADMIN DATA
        final prefs = await SharedPreferences.getInstance();

        await prefs.setInt('admin_id', adminId);
        await prefs.setString('admin_name', adminName);
        await prefs.setString('admin_email', adminEmail);

        debugPrint('SAVED ADMIN ID: $adminId');
        debugPrint('SAVED ADMIN NAME: $adminName');
        debugPrint('SAVED ADMIN EMAIL: $adminEmail');

        if (!mounted) return;

        // OPEN DASHBOARD
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => const DashboardPage(),
          ),
        );
      } else {
        _showMessage(
          data['message']?.toString() ?? 'Invalid email or password',
        );
      }
    } catch (e) {
      if (!mounted) return;

      debugPrint('ADMIN LOGIN ERROR: $e');
      _showMessage('Connection error. Please try again.');
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  // ================= MESSAGE =================

  void _showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: const Color(0xFF202A49),
      ),
    );
  }

  // ================= DISPOSE =================

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  // ================= UI =================

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 28),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // LOGO
                  Center(
                    child: Image.asset(
                      'assets/images/logo.png',
                      height: 100,
                      width: 150,
                      fit: BoxFit.contain,
                    ),
                  ),

                  const SizedBox(height: 30),

                  // TITLE
                  const Center(
                    child: Text(
                      'Admin Login',
                      style: TextStyle(
                        fontFamily: 'Georgia',
                        fontSize: 30,
                        color: Color(0xFF202A49),
                      ),
                    ),
                  ),

                  const SizedBox(height: 8),

                  // SUBTITLE
                  const Center(
                    child: Text(
                      'Welcome back to CuteKaya',
                      style: TextStyle(fontSize: 14, color: Colors.grey),
                    ),
                  ),

                  const SizedBox(height: 40),

                  // EMAIL LABEL
                  const Text(
                    'Email Address',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF202A49),
                    ),
                  ),

                  const SizedBox(height: 8),

                  // EMAIL FIELD
                  TextFormField(
                    controller: _emailController,
                    keyboardType: TextInputType.emailAddress,
                    textInputAction: TextInputAction.next,
                    decoration: InputDecoration(
                      hintText: 'Enter admin email',
                      prefixIcon: const Icon(Icons.email_outlined),
                      filled: true,
                      fillColor: const Color(0xFFF7F8FA),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: BorderSide.none,
                      ),
                    ),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Please enter email';
                      }

                      if (!value.contains('@')) {
                        return 'Enter a valid email';
                      }

                      return null;
                    },
                  ),

                  const SizedBox(height: 22),

                  // PASSWORD LABEL
                  const Text(
                    'Password',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF202A49),
                    ),
                  ),

                  const SizedBox(height: 8),

                  // PASSWORD FIELD
                  TextFormField(
                    controller: _passwordController,
                    obscureText: _obscurePassword,
                    textInputAction: TextInputAction.done,
                    onFieldSubmitted: (_) => _loginAdmin(),
                    decoration: InputDecoration(
                      hintText: 'Enter password',
                      prefixIcon: const Icon(Icons.lock_outline),
                      suffixIcon: IconButton(
                        onPressed: () {
                          setState(() {
                            _obscurePassword = !_obscurePassword;
                          });
                        },
                        icon: Icon(
                          _obscurePassword
                              ? Icons.visibility_off_outlined
                              : Icons.visibility_outlined,
                        ),
                      ),
                      filled: true,
                      fillColor: const Color(0xFFF7F8FA),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: BorderSide.none,
                      ),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter password';
                      }

                      return null;
                    },
                  ),

                  const SizedBox(height: 30),

                  // LOGIN BUTTON
                  SizedBox(
                    width: double.infinity,
                    height: 55,
                    child: ElevatedButton(
                      onPressed: _isLoading ? null : _loginAdmin,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF202A49),
                        foregroundColor: Colors.white,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      child: _isLoading
                          ? const SizedBox(
                              width: 22,
                              height: 22,
                              child: CircularProgressIndicator(
                                color: Colors.white,
                                strokeWidth: 2,
                              ),
                            )
                          : const Text(
                              'LOGIN',
                              style: TextStyle(
                                fontSize: 14,
                                letterSpacing: 2,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                    ),
                  ),

                  const SizedBox(height: 25),

                  // FOOTER
                  const Center(
                    child: Text(
                      'ADMIN PANEL • CUTEKAYA',
                      style: TextStyle(
                        fontSize: 11,
                        letterSpacing: 1.5,
                        color: Colors.grey,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}