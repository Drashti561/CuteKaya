import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'Screens/reset_password_screen.dart';
import 'services/otp_api.dart';

class VerifyOtpScreen extends StatefulWidget {
  final String email;

  const VerifyOtpScreen({super.key, required this.email});

  @override
  State<VerifyOtpScreen> createState() => _VerifyOtpScreenState();
}

class _VerifyOtpScreenState extends State<VerifyOtpScreen> {
  final Color navy = const Color(0xFF171F38);
  final Color background = const Color(0xFFF8F8FF);
  final Color grey = const Color(0xFF666666);

  final List<TextEditingController> controllers = List.generate(
    6,
    (_) => TextEditingController(),
  );

  final List<FocusNode> focusNodes = List.generate(6, (_) => FocusNode());

  bool isLoading = false;
  bool isResending = false;

  String get otp => controllers.map((c) => c.text).join();

  @override
  void dispose() {
    for (var controller in controllers) {
      controller.dispose();
    }

    for (var node in focusNodes) {
      node.dispose();
    }

    super.dispose();
  }

  Future<void> verifyOTP() async {
    if (otp.length != 6) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Please enter 6-digit OTP')));
      return;
    }

    setState(() => isLoading = true);

    try {
      final response = await OtpApi.verifyOtp(widget.email, otp);

      if (!mounted) return;

      if (response['success'] == true) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => ResetPasswordScreen(email: widget.email),
          ),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(response['message'] ?? 'Invalid OTP')),
        );
      }
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Unable to verify OTP')));
    }

    if (mounted) {
      setState(() => isLoading = false);
    }
  }

  Future<void> resendOTP() async {
    setState(() => isResending = true);

    try {
      final response = await OtpApi.sendOtp(widget.email);

      if (!mounted) return;

      if (response['success'] == true) {
        for (var controller in controllers) {
          controller.clear();
        }

        focusNodes[0].requestFocus();

        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text('OTP sent successfully')));
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(response['message'] ?? 'Unable to resend OTP'),
          ),
        );
      }
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Unable to resend OTP')));
    }

    if (mounted) {
      setState(() => isResending = false);
    }
  }

  Widget otpBox(int index) {
    return SizedBox(
      width: 27,
      child: TextField(
        controller: controllers[index],
        focusNode: focusNodes[index],
        keyboardType: TextInputType.number,
        textAlign: TextAlign.center,
        style: TextStyle(fontSize: 16, color: navy),
        maxLength: 1,
        inputFormatters: [FilteringTextInputFormatter.digitsOnly],
        decoration: const InputDecoration(
          counterText: '',
          contentPadding: EdgeInsets.only(bottom: 4),
          enabledBorder: UnderlineInputBorder(
            borderSide: BorderSide(color: Color(0xFFC8C8CE), width: 1.3),
          ),
          focusedBorder: UnderlineInputBorder(
            borderSide: BorderSide(color: Color(0xFF171F38), width: 1.3),
          ),
        ),
        onChanged: (value) {
          if (value.isNotEmpty && index < 5) {
            focusNodes[index + 1].requestFocus();
          }

          if (value.isEmpty && index > 0) {
            focusNodes[index - 1].requestFocus();
          }

          setState(() {});
        },
      ),
    );
  }

  Widget footerItem(IconData icon, String text) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 21, color: const Color(0xFF969FBE)),
        const SizedBox(height: 4),
        Text(
          text,
          textAlign: TextAlign.center,
          style: const TextStyle(color: Color(0xFFC5C5C9), fontSize: 9),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: background,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              // HEADER
              SizedBox(
                height: 60,
                width: double.infinity,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    Positioned(
                      left: 12,
                      child: Image.asset(
                        'assets/images/logo.png',
                        width: 48,
                        height: 42,
                        fit: BoxFit.contain,
                      ),
                    ),
                    Text(
                      'CuteKaya',
                      style: TextStyle(
                        fontFamily: 'Georgia',
                        fontSize: 23,
                        color: navy,
                      ),
                    ),
                  ],
                ),
              ),

              // HEADER DIVIDER
              Container(height: 1, color: const Color(0xFFDADAE3)),

              const SizedBox(height: 30),

              // TITLE
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: Text(
                  'Verify Your Number',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontFamily: 'Georgia',
                    fontSize: 19,
                    color: navy,
                  ),
                ),
              ),

              const SizedBox(height: 12),

              // SUBTITLE
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 25),
                child: Text(
                  'We have sent a 6-digit code to your email.',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 10, color: grey, height: 1.35),
                ),
              ),

              const SizedBox(height: 65),

              // SIX OTP BOXES
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: List.generate(6, otpBox),
                ),
              ),

              const SizedBox(height: 27),

              // VERIFY BUTTON
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 18),
                child: SizedBox(
                  width: double.infinity,
                  height: 46,
                  child: ElevatedButton(
                    onPressed: isLoading ? null : verifyOTP,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: navy,
                      disabledBackgroundColor: navy,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(4),
                      ),
                      elevation: 0,
                    ),
                    child: isLoading
                        ? const SizedBox(
                            height: 18,
                            width: 18,
                            child: CircularProgressIndicator(
                              color: Colors.white,
                              strokeWidth: 2,
                            ),
                          )
                        : const Text(
                            'VERIFY',
                            style: TextStyle(
                              fontSize: 10,
                              letterSpacing: 1,
                              color: Colors.white,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                  ),
                ),
              ),

              const SizedBox(height: 17),

              // RESEND TEXT
              Text(
                "Didn't receive the code?",
                style: TextStyle(color: grey, fontSize: 9),
              ),

              const SizedBox(height: 5),

              GestureDetector(
                onTap: isResending ? null : resendOTP,
                child: Text(
                  isResending ? 'Sending...' : 'Resend Code',
                  style: TextStyle(
                    color: navy,
                    fontSize: 10,
                    decoration: TextDecoration.underline,
                  ),
                ),
              ),

              const SizedBox(height: 45),

              // FOOTER DIVIDER
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Container(height: 1, color: const Color(0xFFE5E5ED)),
              ),

              const SizedBox(height: 18),

              // FOOTER ICONS
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 25),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    footerItem(Icons.eco_outlined, 'VEGAN'),
                    footerItem(
                      Icons.volunteer_activism_outlined,
                      'CRUELTY FREE',
                    ),
                    footerItem(Icons.water_drop_outlined, 'ORGANIC'),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
