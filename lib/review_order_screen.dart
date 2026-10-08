import 'package:flutter/material.dart';
import 'product.dart';
import 'receipt_screen.dart';

class ReviewOrderScreen extends StatelessWidget {
  final Product? product;
  final String? addressTitle;
  final String? addressLine;
  final String? deliveryMethod;
  final String? paymentMethod;
  final double? subtotal;
  final double? shipping;
  final double? total;

  const ReviewOrderScreen({
    super.key,
    this.product,
    this.addressTitle,
    this.addressLine,
    this.deliveryMethod,
    this.paymentMethod,
    this.subtotal,
    this.shipping,
    this.total,
  });

  Color get _darkNavy => const Color(0xFF131D31);
  Color get _textGrey => const Color(0xFF6B7280);
  Color get _borderColor => const Color(0xFFE5E7EB);
  Color get _summaryBgColor => const Color(0xFFF4F6FC);
  Color get _complementaryGold => const Color(0xFFB8860B);

  String _formatPrice(double value) => '₹${value.toStringAsFixed(2)}';

  @override
  Widget build(BuildContext context) {
    // DEBUG
    debugPrint('===== REVIEW SCREEN =====');
    debugPrint('product: ${product?.title}');
    debugPrint('price: ${product?.price}');
    debugPrint('subtotal: $subtotal');
    debugPrint('shipping: $shipping');
    debugPrint('total: $total');
    debugPrint('=========================');

    return Scaffold(
      backgroundColor: Colors.white,

      // ================= APP BAR =================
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
          'Review Order',
          style: TextStyle(
            fontFamily: 'Serif',
            fontSize: 18,
            fontWeight: FontWeight.w500,
            color: _darkNavy,
          ),
        ),
        centerTitle: true,
      ),

      // ================= BODY =================
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 20),

                // Progress bar
                _buildProgressBar(),
                const SizedBox(height: 28),

                // Header
                Text(
                  "Review Your\nOrder",
                  style: TextStyle(
                    fontSize: 32,
                    height: 1.15,
                    fontFamily: 'Serif',
                    fontWeight: FontWeight.w400,
                    color: _darkNavy,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  "Please review your order details before placing it.",
                  style: TextStyle(fontSize: 14, height: 1.5, color: _textGrey),
                ),
                const SizedBox(height: 28),

                // Items
                _buildSectionTitle("Items"),
                const SizedBox(height: 12),
                if (product != null)
                  _buildProductCard()
                else
                  Text(
                    "No product selected",
                    style: TextStyle(fontSize: 14, color: _textGrey),
                  ),
                const SizedBox(height: 24),

                // Shipping address
                _buildSectionTitle("Shipping To"),
                const SizedBox(height: 12),
                _buildInfoCard(
                  icon: Icons.location_on_outlined,
                  title: addressTitle ?? "Primary Residence",
                  subtitle:
                      addressLine ??
                      "482 Botanical Gardens Way, Suite 102, Chelsea, London",
                  onEdit: () => Navigator.pop(context),
                ),
                const SizedBox(height: 24),

                // Delivery
                _buildSectionTitle("Delivery"),
                const SizedBox(height: 12),
                _buildInfoCard(
                  icon: Icons.local_shipping_outlined,
                  title: deliveryMethod ?? "Standard Delivery",
                  subtitle: deliveryMethod == "Express Courier"
                      ? "Next Day Delivery"
                      : "3-5 Business Days",
                  onEdit: () => Navigator.pop(context),
                ),
                const SizedBox(height: 24),

                // Payment
                _buildSectionTitle("Payment"),
                const SizedBox(height: 12),
                _buildInfoCard(
                  icon: Icons.account_balance_wallet_outlined,
                  title: paymentMethod ?? "UPI / Net Banking",
                  subtitle: "Secure 256-bit SSL Encrypted",
                  onEdit: () => Navigator.pop(context),
                ),
                const SizedBox(height: 28),

                // Summary
                _buildPaymentSummary(),
                const SizedBox(height: 28),

                // ============ PAY NOW → RECEIPT ============
                SizedBox(
                  width: double.infinity,
                  height: 55,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => ReceiptScreen(
                            product: product,
                            paymentMethod: paymentMethod,
                            deliveryMethod: deliveryMethod,
                            subtotal: subtotal,
                            shipping: shipping,
                            total: total,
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
                      "PAY NOW",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 13,
                        letterSpacing: 1.5,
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
    );
  }

  // ==========================================
  // PROGRESS BAR
  // ==========================================
  Widget _buildProgressBar() {
    return Row(
      children: [
        _buildStep('1', 'Address', false),
        _buildDivider(),
        _buildStep('2', 'Payment', false),
        _buildDivider(),
        _buildStep('3', 'Review', true),
      ],
    );
  }

  Widget _buildStep(String num, String label, bool active) {
    return Row(
      children: [
        Container(
          width: 22,
          height: 22,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: active ? _darkNavy : Colors.transparent,
            border: Border.all(
              color: active ? _darkNavy : const Color(0xFFBBBCC7),
              width: 1.4,
            ),
          ),
          child: Text(
            num,
            style: TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w700,
              color: active ? Colors.white : const Color(0xFFBBBCC7),
            ),
          ),
        ),
        const SizedBox(width: 8),
        Text(
          label,
          style: TextStyle(
            fontSize: 11,
            letterSpacing: 0.8,
            fontWeight: active ? FontWeight.w600 : FontWeight.w400,
            color: active ? _darkNavy : const Color(0xFF9E9DAA),
          ),
        ),
      ],
    );
  }

  Widget _buildDivider() {
    return const Expanded(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 10),
        child: Divider(color: Color(0xFFD7D9E4), thickness: 1, height: 1),
      ),
    );
  }

  // ==========================================
  // SECTION TITLE
  // ==========================================
  Widget _buildSectionTitle(String text) {
    return Text(
      text.toUpperCase(),
      style: TextStyle(
        fontSize: 11,
        letterSpacing: 2.0,
        fontWeight: FontWeight.w700,
        color: _darkNavy,
      ),
    );
  }

  // ==========================================
  // PRODUCT CARD
  // ==========================================
  Widget _buildProductCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: _borderColor, width: 1),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 70,
            height: 70,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(4),
              color: const Color(0xFFF7F8FA),
            ),
            clipBehavior: Clip.antiAlias,
            child: Image.asset(
              product!.image,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) => const Icon(
                Icons.image_outlined,
                color: Colors.grey,
                size: 24,
              ),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  product!.title.toUpperCase(),
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: _darkNavy,
                    letterSpacing: 0.5,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  "50ml • Qty: 1",
                  style: TextStyle(fontSize: 12, color: _textGrey),
                ),
                const SizedBox(height: 8),
                Text(
                  product!.price,
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: _darkNavy,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ==========================================
  // INFO CARD
  // ==========================================
  Widget _buildInfoCard({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onEdit,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: _borderColor, width: 1),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 20, color: _darkNavy),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: _darkNavy,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: TextStyle(fontSize: 12, color: _textGrey, height: 1.5),
                ),
              ],
            ),
          ),
          GestureDetector(
            onTap: onEdit,
            child: const Text(
              'EDIT',
              style: TextStyle(
                fontSize: 10,
                letterSpacing: 1.2,
                fontWeight: FontWeight.w700,
                color: Color(0xFF6B7280),
                decoration: TextDecoration.underline,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ==========================================
  // PAYMENT SUMMARY
  // ==========================================
  Widget _buildPaymentSummary() {
    final sub =
        subtotal ??
        (product != null
            ? double.tryParse(
                    product!.price.replaceAll(RegExp(r'[^0-9.]'), ''),
                  ) ??
                  0
            : 0);
    final ship = shipping ?? 0;
    final tot = total ?? (sub + ship);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24.0),
      decoration: BoxDecoration(
        color: _summaryBgColor,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Payment Summary",
            style: TextStyle(
              fontSize: 20,
              fontFamily: 'Serif',
              fontWeight: FontWeight.w400,
              color: _darkNavy,
            ),
          ),
          const SizedBox(height: 20),
          _buildSummaryRow("Subtotal", _formatPrice(sub)),
          const SizedBox(height: 10),
          _buildSummaryRow(
            "Shipping",
            ship == 0 ? "Free" : _formatPrice(ship),
            valueColor: ship == 0 ? _complementaryGold : null,
          ),
          const SizedBox(height: 14),
          Divider(color: _borderColor),
          const SizedBox(height: 14),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Total",
                style: TextStyle(
                  fontSize: 20,
                  fontFamily: 'Serif',
                  fontWeight: FontWeight.w400,
                  color: _darkNavy,
                ),
              ),
              Text(
                _formatPrice(tot),
                style: TextStyle(
                  fontSize: 20,
                  fontFamily: 'Serif',
                  fontWeight: FontWeight.w700,
                  color: _darkNavy,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSummaryRow(String label, String value, {Color? valueColor}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: TextStyle(fontSize: 14, color: _textGrey)),
        Text(
          value,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: valueColor ?? _darkNavy,
          ),
        ),
      ],
    );
  }
}
