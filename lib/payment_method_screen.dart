import 'package:flutter/material.dart';
import 'product.dart';
import 'review_order_screen.dart';

class PaymentMethodScreen extends StatefulWidget {
  final Product? product;
  final double? total;

  const PaymentMethodScreen({super.key, this.product, this.total});

  @override
  State<PaymentMethodScreen> createState() => _PaymentMethodScreenState();
}

class _PaymentMethodScreenState extends State<PaymentMethodScreen> {
  // 0 = UPI / Net Banking
  // 1 = Cash on Delivery
  int _selectedMethod = 0;

  // Custom Colors
  final Color _darkNavy = const Color(0xFF131D31);
  final Color _textGrey = const Color(0xFF6B7280);
  final Color _borderColor = const Color(0xFFE5E7EB);
  final Color _summaryBgColor = const Color(0xFFF4F6FC);

  String _formatPrice(double value) => '₹${value.toStringAsFixed(2)}';

  double get _subtotal {
    if (widget.product == null) return 0;
    final raw = widget.product!.price.replaceAll(RegExp(r'[^0-9.]'), '');
    return double.tryParse(raw) ?? 0;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      // =========================================================
      // APP BAR
      // =========================================================
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        scrolledUnderElevation: 0,
        surfaceTintColor: Colors.transparent,
        automaticallyImplyLeading: false,
        titleSpacing: 0,
        title: Row(
          children: [
            // Back arrow
            IconButton(
              icon: const Icon(
                Icons.arrow_back,
                color: Color(0xFF1B233D),
                size: 22,
              ),
              onPressed: () => Navigator.pop(context),
              padding: const EdgeInsets.symmetric(horizontal: 6),
              constraints: const BoxConstraints(minWidth: 36, minHeight: 36),
            ),

            // Logo
            Image.asset(
              'assets/images/logo.png',
              height: 30,
              width: 30,
              fit: BoxFit.contain,
              errorBuilder: (context, error, stackTrace) =>
                  const Icon(Icons.spa, color: Color(0xFF1B233D), size: 24),
            ),

            // Center: CuteKaya
            const Expanded(
              child: Center(
                child: Text(
                  'CuteKaya',
                  style: TextStyle(
                    color: Color(0xFF1B233D),
                    fontWeight: FontWeight.w600,
                    fontSize: 20,
                    fontFamily: 'Serif',
                    letterSpacing: 0.3,
                  ),
                ),
              ),
            ),

            // Cart icon
            IconButton(
              icon: const Icon(
                Icons.shopping_bag_outlined,
                color: Color(0xFF1B233D),
                size: 22,
              ),
              onPressed: () {},
              padding: EdgeInsets.zero,
              constraints: const BoxConstraints(minWidth: 34, minHeight: 34),
              visualDensity: VisualDensity.compact,
            ),
            const SizedBox(width: 6),
          ],
        ),
      ),

      // =========================================================
      // BODY
      // =========================================================
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 20),

                // Header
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

                // UPI / Net Banking
                _buildPaymentOption(
                  index: 0,
                  title: "UPI / Net Banking",
                  subtitle: "Google Pay, PhonePe, All Major Banks",
                  icon: Icons.account_balance_outlined,
                ),
                const SizedBox(height: 16),

                // Cash on Delivery
                _buildPaymentOption(
                  index: 1,
                  title: "Cash on Delivery",
                  subtitle: "Pay with cash upon delivery",
                  icon: Icons.local_shipping_outlined,
                ),

                const SizedBox(height: 40),

                // Payment Summary — DYNAMIC
                _buildPaymentSummary(),

                const SizedBox(height: 30),

                // REVIEW ORDER → ReviewOrderScreen
                SizedBox(
                  width: double.infinity,
                  height: 55,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => ReviewOrderScreen(
                            product: widget.product,
                            total: widget.total,
                            paymentMethod: _selectedMethod == 0
                                ? "UPI / Net Banking"
                                : "Cash on Delivery",
                          ),
                        ),
                      );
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

                // Secure text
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
        ),
      ),

      // =========================================================
      // BOTTOM NAV
      // =========================================================
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          border: Border(top: BorderSide(color: Color(0xFFF0F0F2), width: 1.0)),
        ),
        child: BottomNavigationBar(
          currentIndex: 1,
          onTap: (index) {},
          type: BottomNavigationBarType.fixed,
          backgroundColor: Colors.white,
          elevation: 0,
          selectedItemColor: const Color(0xFF192038),
          unselectedItemColor: const Color(0xFF9E9DAA),
          selectedFontSize: 9.0,
          unselectedFontSize: 9.0,
          items: const [
            BottomNavigationBarItem(
              icon: Padding(
                padding: EdgeInsets.only(bottom: 3),
                child: Icon(Icons.home_outlined, size: 20),
              ),
              activeIcon: Padding(
                padding: EdgeInsets.only(bottom: 3),
                child: Icon(Icons.home, size: 20),
              ),
              label: 'HOME',
            ),
            BottomNavigationBarItem(
              icon: Padding(
                padding: EdgeInsets.only(bottom: 3),
                child: Icon(Icons.search, size: 20),
              ),
              activeIcon: Padding(
                padding: EdgeInsets.only(bottom: 3),
                child: Icon(Icons.search, size: 20),
              ),
              label: 'SHOP',
            ),
            BottomNavigationBarItem(
              icon: Padding(
                padding: EdgeInsets.only(bottom: 3),
                child: Icon(Icons.favorite_outline, size: 20),
              ),
              activeIcon: Padding(
                padding: EdgeInsets.only(bottom: 3),
                child: Icon(Icons.favorite, size: 20),
              ),
              label: 'WISHLIST',
            ),
            BottomNavigationBarItem(
              icon: Padding(
                padding: EdgeInsets.only(bottom: 3),
                child: Icon(Icons.person_outline, size: 20),
              ),
              activeIcon: Padding(
                padding: EdgeInsets.only(bottom: 3),
                child: Icon(Icons.person, size: 20),
              ),
              label: 'ACCOUNT',
            ),
          ],
        ),
      ),
    );
  }

  // ==========================================
  // Payment Option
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
          color: const Color(0xFFF8F9FA),
          borderRadius: BorderRadius.circular(6),
          border: Border.all(
            color: isSelected ? _darkNavy : _borderColor,
            width: isSelected ? 1.5 : 1.0,
          ),
        ),
        child: Row(
          children: [
            // Radio button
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

            // Title + subtitle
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

            // Trailing icon
            Icon(icon, color: Colors.grey[500], size: 24),
          ],
        ),
      ),
    );
  }

  // ==========================================
  // PAYMENT SUMMARY — DYNAMIC
  // ==========================================
  Widget _buildPaymentSummary() {
    final sub = _subtotal;
    final tot = widget.total ?? sub;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24.0),
      decoration: BoxDecoration(
        color: _summaryBgColor,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Stack(
        children: [
          // Watermark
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

              // Subtotal — DYNAMIC
              _buildSummaryRow("Subtotal", _formatPrice(sub), isBold: false),
              const SizedBox(height: 12),

              // Shipping
              _buildSummaryRow("Shipping", "Free", isBold: false),
              const SizedBox(height: 16),

              Divider(color: _borderColor),
              const SizedBox(height: 16),

              // Total — DYNAMIC (shipping ma je hato e j)
              _buildSummaryRow("Total", _formatPrice(tot), isBold: true),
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
