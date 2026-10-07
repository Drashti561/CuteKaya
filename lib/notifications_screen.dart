import 'package:flutter/material.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Notice we only return the scrolling list here.
    // The AppBar, Drawer, and BottomNav are handled by CustomScaffold.
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Page Title
          const Padding(
            padding: EdgeInsets.fromLTRB(20, 10, 20, 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Notifications",
                  style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.w400,
                    color: Color(0xFF1A1A1A),
                  ),
                ),
                SizedBox(height: 8),
                // The small underline decoration
                SizedBox(
                  width: 60,
                  child: Divider(color: Colors.grey, thickness: 1.5),
                ),
              ],
            ),
          ),

          // Section: New For You
          _buildSectionHeader("NEW FOR YOU", "3 UPDATES"),
          _buildNotificationItem(
            icon: Icons.local_shipping_outlined,
            title: "Your Order is Shipped",
            body:
                "Exciting news! Your botanical package is on its way. Track your order for live updates.",
            time: "2h ago",
            isUnread: true,
            showImage: false,
          ),
          _buildNotificationItem(
            // Placeholder image for the serum
            imageUrl:
                "https://images.unsplash.com/photo-1620916566398-39f1143ab7be?auto=format&fit=crop&q=80&w=100&h=100",
            title: "Seasonal Glow Awaits",
            body:
                "Enjoy 15% off the 'Botanical Glow Serum' for a limited time. Rediscover your radiance.",
            time: "5h ago",
            isUnread: true,
            showImage: true,
          ),
          _buildNotificationItem(
            icon: Icons.eco_outlined, // Leaf icon
            title: "Flocare Collection Launch",
            body:
                "Introducing the Flocare hair mask collection. Infused with floral extracts for deep restoration.",
            time: "8h ago",
            isUnread: true,
            showImage: false,
          ),

          const SizedBox(height: 30),

          // Section: Earlier
          _buildSectionHeader("EARLIER", ""),
          _buildNotificationItem(
            icon: Icons.star_border_rounded,
            title: "Points Earned",
            body:
                "Thank you for sharing your journey. 50 points have been added to your profile for your last review.",
            time: "2 days ago",
            isUnread: false,
            showImage: false,
          ),
          _buildNotificationItem(
            icon: Icons.inventory_2_outlined, // Box icon
            title: "Delivered",
            body:
                "Your order #CK9283 was delivered successfully. We hope you enjoy your new essentials.",
            time: "3 days ago",
            isUnread: false,
            showImage: false,
          ),
          const SizedBox(height: 40),
        ],
      ),
    );
  }

  // --- Helper Widgets ---

  Widget _buildSectionHeader(String title, String trailingText) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              letterSpacing: 1.2,
              color: Color(0xFF333333),
            ),
          ),
          if (trailingText.isNotEmpty)
            Text(
              trailingText,
              style: const TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w500,
                color: Colors.grey,
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildNotificationItem({
    IconData? icon,
    String? imageUrl,
    required String title,
    required String body,
    required String time,
    required bool isUnread,
    required bool showImage,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(bottom: BorderSide(color: Color(0xFFEEEEEE))),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Icon or Image Box
          Container(
            height: 48,
            width: 48,
            decoration: BoxDecoration(
              color: const Color(0xFFF3F5F7),
              borderRadius: BorderRadius.circular(12),
            ),
            child: showImage && imageUrl != null
                ? ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.network(imageUrl, fit: BoxFit.cover),
                  )
                : Icon(icon, color: Colors.black54, size: 22),
          ),
          const SizedBox(width: 16),
          // Text Content
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        title,
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF1A1A1A),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      time,
                      style: TextStyle(fontSize: 12, color: Colors.grey[500]),
                    ),
                    if (isUnread) ...[
                      const SizedBox(width: 8),
                      Container(
                        height: 6,
                        width: 6,
                        decoration: const BoxDecoration(
                          color: Color(0xFF1A1A1A),
                          shape: BoxShape.circle,
                        ),
                      ),
                    ],
                  ],
                ),
                const SizedBox(height: 6),
                Text(
                  body,
                  style: TextStyle(
                    fontSize: 13,
                    height: 1.4,
                    color: Colors.grey[600],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
