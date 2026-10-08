import 'package:flutter/material.dart';
import 'package:cutekaya/write_review_screen.dart';
import 'product.dart';

class ReceiptScreen extends StatelessWidget {
  final Product? product;
  final String? paymentMethod;
  final String? deliveryMethod;
  final double? subtotal;
  final double? shipping;
  final double? total;

  const ReceiptScreen({
    super.key,
    this.product,
    this.paymentMethod,
    this.deliveryMethod,
    this.subtotal,
    this.shipping,
    this.total,
  });

  Color get _darkNavy => const Color(0xFF131D31);
  Color get _textGrey => const Color(0xFF6B7280);
  Color get _lightGrey => const Color(0xFF9E9DAA);
  Color get _borderColor => const Color(0xFFE5E7EB);
  Color get _boxBg => const Color(0xFFF8F9FA);

  // ==========================================
  // DYNAMIC VALUES
  // ==========================================
  double get _productPrice {
    if (product == null) return 0;
    final raw = product!.price.replaceAll(RegExp(r'[^0-9.]'), '');
    return double.tryParse(raw) ?? 0;
  }

  double get _subtotalValue => subtotal ?? _productPrice;
  double get _shippingValue => shipping ?? 0;
  double get _vatValue => _subtotalValue * 0.05;
  double get _totalValue => total ?? (_subtotalValue + _shippingValue);

  String _formatPrice(double value) => '₹${value.toStringAsFixed(2)}';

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
            IconButton(
              icon: Icon(Icons.menu, color: _darkNavy, size: 22),
              onPressed: () {},
              padding: const EdgeInsets.symmetric(horizontal: 6),
              constraints: const BoxConstraints(minWidth: 36, minHeight: 36),
            ),
            Image.asset(
              'assets/images/logo.png',
              height: 30,
              width: 30,
              fit: BoxFit.contain,
              errorBuilder: (context, error, stackTrace) =>
                  Icon(Icons.spa, color: _darkNavy, size: 24),
            ),
            Expanded(
              child: Center(
                child: Text(
                  'CuteKaya',
                  style: TextStyle(
                    color: _darkNavy,
                    fontWeight: FontWeight.w600,
                    fontSize: 20,
                    fontFamily: 'Serif',
                    letterSpacing: 0.3,
                  ),
                ),
              ),
            ),
            IconButton(
              icon: Icon(Icons.search, color: _darkNavy, size: 22),
              onPressed: () {},
              padding: EdgeInsets.zero,
              constraints: const BoxConstraints(minWidth: 34, minHeight: 34),
              visualDensity: VisualDensity.compact,
            ),
            IconButton(
              icon: Icon(
                Icons.notifications_none_outlined,
                color: _darkNavy,
                size: 22,
              ),
              onPressed: () {},
              padding: EdgeInsets.zero,
              constraints: const BoxConstraints(minWidth: 34, minHeight: 34),
              visualDensity: VisualDensity.compact,
            ),
            IconButton(
              icon: Icon(
                Icons.shopping_bag_outlined,
                color: _darkNavy,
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

                // ================= RECEIPT CARD =================
                _buildDashedBorder(
                  child: Padding(
                    padding: const EdgeInsets.all(24.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Cutekaya",
                          style: TextStyle(
                            fontSize: 32,
                            fontFamily: 'Serif',
                            fontWeight: FontWeight.w400,
                            color: _darkNavy,
                          ),
                        ),
                        const SizedBox(height: 14),
                        _buildAddressLine("1417 GREEN STREET, KENSINGTON"),
                        _buildAddressLine("LONDON, W8 4BA"),
                        _buildAddressLine("PHONE: 01 100 23112"),
                        _buildAddressLine("UNITED KINGDOM"),
                        _buildAddressLine("VAT: GB 123 456 789"),
                        const SizedBox(height: 24),

                        Text(
                          "R E C E I P T",
                          style: TextStyle(
                            fontSize: 22,
                            fontFamily: 'Serif',
                            fontWeight: FontWeight.w400,
                            color: _darkNavy,
                            letterSpacing: 2.0,
                          ),
                        ),
                        const SizedBox(height: 20),
                        Divider(color: _borderColor, thickness: 1),
                        const SizedBox(height: 20),

                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(child: _buildLabelValue("ORDER", "#456")),
                            Expanded(
                              child: _buildLabelValue(
                                "METHOD",
                                paymentMethod ?? "VISA",
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 18),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: _buildLabelValue(
                                "DATE",
                                "25 - FEB - 2024",
                              ),
                            ),
                            Expanded(
                              child: _buildLabelValue("CURRENCY", "GBP (₹)"),
                            ),
                          ],
                        ),
                        const SizedBox(height: 26),

                        _buildSectionLabel("BILLING DETAILS"),
                        const SizedBox(height: 10),
                        _buildBoldLine("Eleanor Sterling"),
                        _buildAddressLine("45 High Street, Kensington"),
                        _buildAddressLine("London, W8 5SA"),
                        _buildAddressLine("United Kingdom"),
                        _buildAddressLine("e.sterling@example.com"),
                        const SizedBox(height: 24),

                        _buildSectionLabel("SHIPPING DETAILS"),
                        const SizedBox(height: 10),
                        _buildBoldLine("Eleanor Sterling"),
                        _buildAddressLine("45 High Street, Kensington"),
                        _buildAddressLine("London, W8 5SA"),
                        _buildAddressLine("United Kingdom"),
                        _buildAddressLine(
                          deliveryMethod == "Express Courier"
                              ? "Express delivery (Next day)"
                              : "Standard delivery (3-5 business days)",
                        ),
                        const SizedBox(height: 28),

                        // TABLE HEADER
                        Row(
                          children: [
                            Expanded(
                              flex: 5,
                              child: Text(
                                "DESCRIPTION",
                                style: TextStyle(
                                  fontSize: 10,
                                  letterSpacing: 1.5,
                                  fontWeight: FontWeight.w700,
                                  color: _lightGrey,
                                ),
                              ),
                            ),
                            Expanded(
                              flex: 2,
                              child: Text(
                                "QTY",
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 10,
                                  letterSpacing: 1.5,
                                  fontWeight: FontWeight.w700,
                                  color: _lightGrey,
                                ),
                              ),
                            ),
                            Expanded(
                              flex: 3,
                              child: Text(
                                "UNIT PRICE",
                                textAlign: TextAlign.right,
                                style: TextStyle(
                                  fontSize: 10,
                                  letterSpacing: 1.5,
                                  fontWeight: FontWeight.w700,
                                  color: _lightGrey,
                                ),
                              ),
                            ),
                            Expanded(
                              flex: 3,
                              child: Text(
                                "TOTAL",
                                textAlign: TextAlign.right,
                                style: TextStyle(
                                  fontSize: 10,
                                  letterSpacing: 1.5,
                                  fontWeight: FontWeight.w700,
                                  color: _lightGrey,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Divider(color: _borderColor, thickness: 1),
                        const SizedBox(height: 14),

                        // DYNAMIC PRODUCT ROW
                        if (product != null)
                          _buildProductRow(
                            imagePath: product!.image,
                            name: product!.title.toUpperCase(),
                            subtitle: "50ml, High Performance",
                            qty: "01",
                            unitPrice: product!.price,
                            total: product!.price,
                          )
                        else
                          Text(
                            "No product",
                            style: TextStyle(fontSize: 13, color: _textGrey),
                          ),

                        const SizedBox(height: 20),
                        Divider(color: _borderColor, thickness: 1),
                        const SizedBox(height: 20),

                        _buildSummaryRow(
                          "SUBTOTAL",
                          _formatPrice(_subtotalValue),
                        ),
                        const SizedBox(height: 10),
                        _buildSummaryRow(
                          "SHIPPING",
                          _shippingValue == 0
                              ? "Free"
                              : _formatPrice(_shippingValue),
                        ),
                        const SizedBox(height: 10),
                        _buildSummaryRow(
                          "TAX (VAT 5%)",
                          _formatPrice(_vatValue),
                        ),
                        const SizedBox(height: 16),
                        Divider(color: _borderColor, thickness: 1),
                        const SizedBox(height: 16),

                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              "Total Amount",
                              style: TextStyle(
                                fontSize: 22,
                                fontFamily: 'Serif',
                                fontWeight: FontWeight.w400,
                                color: _darkNavy,
                              ),
                            ),
                            Text(
                              _formatPrice(_totalValue),
                              style: TextStyle(
                                fontSize: 22,
                                fontFamily: 'Serif',
                                fontWeight: FontWeight.w700,
                                color: _darkNavy,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 30),
                        Divider(color: _borderColor, thickness: 1),
                        const SizedBox(height: 30),

                        Center(
                          child: Text(
                            "Thank you for choosing Cutekaya.",
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 18,
                              fontFamily: 'Serif',
                              fontWeight: FontWeight.w400,
                              color: _darkNavy,
                            ),
                          ),
                        ),
                        const SizedBox(height: 14),
                        Center(
                          child: Text(
                            "Your order will be shipped shortly. For returns or exchanges, please contact our support team. We hope you enjoy your products and look forward to seeing you again.",
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 12,
                              height: 1.6,
                              color: _textGrey,
                            ),
                          ),
                        ),
                        const SizedBox(height: 22),

                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.star_border,
                              size: 22,
                              color: _lightGrey,
                            ),
                            const SizedBox(width: 22),
                            Icon(Icons.refresh, size: 22, color: _lightGrey),
                            const SizedBox(width: 22),
                            Icon(
                              Icons.share_outlined,
                              size: 22,
                              color: _lightGrey,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 24),

                // ================= NOTE BOX =================
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: _boxBg,
                    border: Border.all(color: _borderColor, width: 1),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(
                        Icons.receipt_long_outlined,
                        size: 22,
                        color: _darkNavy,
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Text(
                          "Please keep this receipt for your records. Returns or exchanges must be made within 30 days of the purchase date. Products must be in their original packaging and in the same condition as received.",
                          style: TextStyle(
                            fontSize: 12,
                            height: 1.6,
                            color: _textGrey,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 24),

                // ================= CONTINUE SHOPPING =================
                SizedBox(
                  width: double.infinity,
                  height: 55,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.of(context).popUntil((route) => route.isFirst);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: _darkNavy,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(4),
                      ),
                      elevation: 0,
                    ),
                    child: const Text(
                      "CONTINUE SHOPPING",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 13,
                        letterSpacing: 1.5,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 12),

                // ================= WRITE REVIEW =================
                SizedBox(
                  width: double.infinity,
                  height: 55,
                  child: OutlinedButton.icon(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              WriteReviewScreen(product: product),
                        ),
                      );
                    },
                    icon: Icon(
                      Icons.rate_review_outlined,
                      size: 18,
                      color: _darkNavy,
                    ),
                    label: Text(
                      "WRITE REVIEW",
                      style: TextStyle(
                        color: _darkNavy,
                        fontSize: 13,
                        letterSpacing: 1.5,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    style: OutlinedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: _darkNavy,
                      side: BorderSide(color: _darkNavy, width: 1.2),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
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
  // DASHED BORDER
  // ==========================================
  Widget _buildDashedBorder({required Widget child}) {
    return CustomPaint(
      painter: _DashedRectPainter(color: _borderColor),
      child: child,
    );
  }

  // ==========================================
  // HELPERS
  // ==========================================
  Widget _buildAddressLine(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 12,
          height: 1.5,
          color: _textGrey,
          letterSpacing: 0.3,
        ),
      ),
    );
  }

  Widget _buildBoldLine(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.w700,
          color: _darkNavy,
        ),
      ),
    );
  }

  Widget _buildSectionLabel(String text) {
    return Text(
      text,
      style: TextStyle(
        fontSize: 11,
        letterSpacing: 1.8,
        fontWeight: FontWeight.w700,
        color: _lightGrey,
      ),
    );
  }

  Widget _buildLabelValue(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 10,
            letterSpacing: 1.5,
            fontWeight: FontWeight.w700,
            color: _lightGrey,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: _darkNavy,
          ),
        ),
      ],
    );
  }

  Widget _buildProductRow({
    required String imagePath,
    required String name,
    required String subtitle,
    required String qty,
    required String unitPrice,
    required String total,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 56,
          height: 56,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(4),
            color: const Color(0xFFF7F8FA),
          ),
          clipBehavior: Clip.antiAlias,
          child: Image.asset(
            imagePath,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) =>
                Icon(Icons.image_outlined, color: _lightGrey, size: 22),
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          flex: 5,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                name,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  color: _darkNavy,
                  height: 1.3,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                subtitle,
                style: TextStyle(fontSize: 11, color: _lightGrey, height: 1.3),
              ),
            ],
          ),
        ),
        Expanded(
          flex: 2,
          child: Text(
            qty,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: _darkNavy,
            ),
          ),
        ),
        Expanded(
          flex: 3,
          child: Text(
            unitPrice,
            textAlign: TextAlign.right,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: _darkNavy,
            ),
          ),
        ),
        Expanded(
          flex: 3,
          child: Text(
            total,
            textAlign: TextAlign.right,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: _darkNavy,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSummaryRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 11,
            letterSpacing: 1.5,
            fontWeight: FontWeight.w700,
            color: _lightGrey,
          ),
        ),
        Text(
          value,
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w700,
            color: _darkNavy,
          ),
        ),
      ],
    );
  }
}

// =========================================================
// DASHED BORDER PAINTER
// =========================================================
class _DashedRectPainter extends CustomPainter {
  final Color color;
  _DashedRectPainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 1
      ..style = PaintingStyle.stroke;

    const dashWidth = 5.0;
    const dashSpace = 4.0;

    double x = 0;
    while (x < size.width) {
      canvas.drawLine(Offset(x, 0), Offset(x + dashWidth, 0), paint);
      x += dashWidth + dashSpace;
    }

    x = 0;
    while (x < size.width) {
      canvas.drawLine(
        Offset(x, size.height),
        Offset(x + dashWidth, size.height),
        paint,
      );
      x += dashWidth + dashSpace;
    }

    double y = 0;
    while (y < size.height) {
      canvas.drawLine(Offset(0, y), Offset(0, y + dashWidth), paint);
      y += dashWidth + dashSpace;
    }

    y = 0;
    while (y < size.height) {
      canvas.drawLine(
        Offset(size.width, y),
        Offset(size.width, y + dashWidth),
        paint,
      );
      y += dashWidth + dashSpace;
    }
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}
