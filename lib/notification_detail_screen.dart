import 'package:flutter/material.dart';

class NotificationDetailScreen extends StatelessWidget {
  final IconData? icon;
  final String? imagePath;
  final String title;
  final String body;
  final String time;
  final bool showImage;

  const NotificationDetailScreen({
    super.key,
    this.icon,
    this.imagePath,
    required this.title,
    required this.body,
    required this.time,
    this.showImage = false,
  });

  Color get _darkNavy => const Color(0xFF131D31);
  Color get _textGrey => const Color(0xFF6B7280);
  Color get _borderColor => const Color(0xFFE5E7EB);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        scrolledUnderElevation: 0,
        surfaceTintColor: Colors.transparent,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: _darkNavy),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'Notification',
          style: TextStyle(
            fontFamily: 'Serif',
            fontSize: 18,
            fontWeight: FontWeight.w500,
            color: _darkNavy,
          ),
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // IMAGE (jo hoy)
                if (showImage && imagePath != null)
                  Container(
                    width: double.infinity,
                    height: 220,
                    decoration: BoxDecoration(
                      color: const Color(0xFFF7F8FA),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    clipBehavior: Clip.antiAlias,
                    child: Image.asset(
                      imagePath!,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) => Icon(
                        icon ?? Icons.image_outlined,
                        size: 60,
                        color: _textGrey,
                      ),
                    ),
                  )
                // ICON (jo image nathi)
                else
                  Container(
                    width: 70,
                    height: 70,
                    decoration: BoxDecoration(
                      color: const Color(0xFFF3F5F7),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Icon(
                      icon ?? Icons.notifications_none,
                      size: 32,
                      color: _darkNavy,
                    ),
                  ),

                const SizedBox(height: 24),

                // Time
                Text(
                  time,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 1.0,
                    color: _textGrey,
                  ),
                ),
                const SizedBox(height: 8),

                // Title
                Text(
                  title,
                  style: TextStyle(
                    fontFamily: 'Serif',
                    fontSize: 24,
                    fontWeight: FontWeight.w500,
                    color: _darkNavy,
                    height: 1.25,
                  ),
                ),
                const SizedBox(height: 16),
                Container(width: 50, height: 1.2, color: _borderColor),
                const SizedBox(height: 20),

                // Body
                Text(
                  body,
                  style: TextStyle(fontSize: 15, height: 1.7, color: _textGrey),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
