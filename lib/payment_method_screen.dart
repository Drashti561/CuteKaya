import 'package:flutter/material.dart';

class PaymentMethodScreen extends StatefulWidget {
  const PaymentMethodScreen({super.key});

  @override
  State<PaymentMethodScreen> createState() => _PaymentMethodScreenState();
}

class _PaymentMethodScreenState extends State<PaymentMethodScreen> {
  // State for selected payment method
  // 0 = UPI / Net Banking
  // 1 = Cash on Delivery
  int _selectedMethod = 0;

  // Custom Colors
  final Color _darkNavy = const Color(0xFF131D31);
  final Color _textGrey = const Color(0xFF6B7280);
  final Color _borderColor = const Color(0xFFE5E7EB);
  final Color _summaryBgColor = const Color(0xFFF4F6FC); // Light lavender/blue

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 20),

            // --- Header Section ---
            Text(
              "Select Payment\nMethod",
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
              "Choose how you'd like to pay for your botanical essentials.",
              style: TextStyle(fontSize: 15, height: 1.5, color: _textGrey),
            ),
            const SizedBox(height: 30),

            // --- Payment Option 1: UPI / Net Banking ---
            _buildPaymentOption(
              index: 0,
              title: "UPI / Net Banking",
              subtitle: "Google Pay, PhonePe, All Major Banks",
              icon: Icons.account_balance_outlined,
            ),
            const SizedBox(height: 16),

            // --- Payment Option 2: Cash on Delivery ---
            _buildPaymentOption(
              index: 1,
              title: "Cash on Delivery",
              subtitle: "Pay with cash upon delivery",
              icon: Icons.local_shipping_outlined,
            ),

            const SizedBox(height: 40),

            // --- Payment Summary Card ---
            _buildPaymentSummary(),

            const SizedBox(height: 30),

            // --- Review Order Button ---
            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                onPressed: () {
                  // Proceed to final review
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: _darkNavy,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(4),
                  ),
                  elevation: 0,
                ),
                child: const Text(
                  "REVIEW ORDER",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 13,
                    letterSpacing: 1.2,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),

            // --- Secure Payment Text ---
            Center(
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.lock_outline, size: 14, color: _textGrey),
                  const SizedBox(width: 6),
                  Text(
                    "Secure 256-bit SSL Encrypted Payment",
                    style: TextStyle(fontSize: 12, color: _textGrey),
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

  // ==========================================
  // Helper Widget: Payment Option Card
  // ==========================================
  Widget _buildPaymentOption({
    required int index,
    required String title,
    required String subtitle,
    required IconData icon,
  }) {
    bool isSelected = _selectedMethod == index;

    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedMethod = index;
        });
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
        decoration: BoxDecoration(
          color: const Color(0xFFF8F9FA), // Very light grey background
          borderRadius: BorderRadius.circular(6),
          border: Border.all(
            color: isSelected ? _darkNavy : _borderColor,
            width: isSelected ? 1.5 : 1.0,
          ),
        ),
        child: Row(
          children: [
            // Custom Radio Button
            Container(
              width: 24,
              height: 24,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: isSelected ? _darkNavy : _textGrey,
                  width: isSelected ? 6 : 1.5,
                ),
                color: Colors.white,
              ),
            ),
            const SizedBox(width: 16),

            // Text Details
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: _darkNavy,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: TextStyle(fontSize: 13, color: _textGrey),
                  ),
                ],
              ),
            ),

            // Trailing Icon
            Icon(icon, color: Colors.grey[500], size: 24),
          ],
        ),
      ),
    );
  }

  // ==========================================
  // Helper Widget: Payment Summary Card
  // ==========================================
  Widget _buildPaymentSummary() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24.0),
      decoration: BoxDecoration(
        color: _summaryBgColor,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Stack(
        children: [
          // Background Watermark (Faint Leaf/Logo)
          Positioned(
            top: -20,
            right: -20,
            child: Opacity(
              opacity: 0.04,
              child: Icon(Icons.spa_outlined, size: 160, color: Colors.black),
            ),
          ),

          // Content
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Payment Summary",
                style: TextStyle(
                  fontSize: 22,
                  fontFamily: 'Serif',
                  fontWeight: FontWeight.w400,
                  color: _darkNavy,
                ),
              ),
              const SizedBox(height: 24),

              // Subtotal
              _buildSummaryRow("Subtotal", "₹124.00", isBold: false),
              const SizedBox(height: 12),

              // Shipping
              _buildSummaryRow("Shipping", "Free", isBold: false),
              const SizedBox(height: 16),

              Divider(color: _borderColor),
              const SizedBox(height: 16),

              // Total
              _buildSummaryRow("Total", "₹124.00", isBold: true),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSummaryRow(String label, String value, {required bool isBold}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: isBold ? 20 : 15,
            fontFamily: isBold ? 'Serif' : null,
            fontWeight: FontWeight.w400,
            color: isBold ? _darkNavy : _textGrey,
          ),
        ),
        Text(
          value,
          style: TextStyle(
            fontSize: isBold ? 20 : 15,
            fontFamily: isBold ? 'Serif' : null,
            fontWeight: FontWeight.w600,
            color: _darkNavy,
          ),
        ),
      ],
    );
  }
}
