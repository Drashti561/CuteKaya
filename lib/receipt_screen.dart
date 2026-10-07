import 'package:flutter/material.dart';

class ReceiptScreen extends StatelessWidget {
  const ReceiptScreen({super.key});

  final Color _darkNavy = const Color(0xFF131D31);
  final Color _textGrey = const Color(0xFF6B7280);
  final Color _textDark = const Color(0xFF1F2937);
  final Color _labelGrey = const Color(0xFF9CA3AF);
  final Color _borderColor = const Color(0xFFD1D5DB);

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 24.0),
      child: Column(
        children: [
          // --- Main Receipt Container ---
          CustomPaint(
            painter: DottedBorderPainter(color: _borderColor),
            child: Container(
              width: double.infinity,
              color: Colors.white,
              padding: const EdgeInsets.all(24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // --- Header Section ---
                  Text(
                    "Cutekaya",
                    style: TextStyle(
                      fontSize: 30,
                      fontFamily: 'Serif',
                      fontWeight: FontWeight.w400,
                      color: _darkNavy,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    "1417 GREEN STREET, KENSINGTON\nLONDON, W8 4BA\nPHONE: 01 100 23112\nUNITED KINGDOM\nVAT: GB 123 456 789",
                    style: TextStyle(
                      fontSize: 13,
                      height: 1.5,
                      color: _textGrey,
                    ),
                  ),
                  const SizedBox(height: 20),
                  Text(
                    "RECEIPT",
                    style: TextStyle(
                      fontSize: 26,
                      fontFamily: 'Serif',
                      fontWeight: FontWeight.w400,
                      color: _darkNavy,
                      letterSpacing: 1.0,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Divider(color: _borderColor),
                  const SizedBox(height: 16),

                  // --- Order Info Grid ---
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(child: _buildInfoColumn("ORDER", "#456")),
                      Expanded(child: _buildInfoColumn("METHOD", "VISA")),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: _buildInfoColumn("DATE", "25 - FEB - 2024"),
                      ),
                      Expanded(child: _buildInfoColumn("CURRENCY", "GBP (£)")),
                    ],
                  ),
                  const SizedBox(height: 30),

                  // --- Billing Details ---
                  _buildSectionLabel("BILLING DETAILS"),
                  const SizedBox(height: 10),
                  _buildAddressBlock(
                    name: "Eleanor Sterling",
                    address:
                        "45 High Street, Kensington\nLondon, W8 5SA\nUnited Kingdom\ne.sterling@example.com",
                  ),
                  const SizedBox(height: 24),

                  // --- Shipping Details ---
                  _buildSectionLabel("SHIPPING DETAILS"),
                  const SizedBox(height: 10),
                  _buildAddressBlock(
                    name: "Eleanor Sterling",
                    address:
                        "45 High Street, Kensington\nLondon, W8 5SA\nUnited Kingdom\nStandard delivery (3-5 business days)",
                  ),
                  const SizedBox(height: 30),

                  // --- Product Table ---
                  _buildProductTable(),
                  const SizedBox(height: 24),
                  Divider(color: _borderColor),
                  const SizedBox(height: 16),

                  // --- Price Summary ---
                  _buildSummaryRow("SUBTOTAL", "₹1430.00"),
                  _buildSummaryRow("SHIPPING", "₹20.00"),
                  _buildSummaryRow("TAX (VAT 20%)", "₹100.00"),
                  const SizedBox(height: 16),
                  Divider(color: _borderColor),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Total Amount",
                        style: TextStyle(
                          fontSize: 20,
                          fontFamily: 'Serif',
                          fontWeight: FontWeight.w400,
                          color: _darkNavy,
                        ),
                      ),
                      Text(
                        "₹1550.00",
                        style: TextStyle(
                          fontSize: 20,
                          fontFamily: 'Serif',
                          fontWeight: FontWeight.w600,
                          color: _darkNavy,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 40),

                  // --- Footer Section ---
                  Center(
                    child: Column(
                      children: [
                        Text(
                          "Thank you for choosing Cutekaya.",
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 20,
                            fontFamily: 'Serif',
                            fontWeight: FontWeight.w400,
                            color: _darkNavy,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Text(
                          "Your order will be shipped shortly. For returns or exchanges, please contact our support team. We hope you enjoy your products and look forward to seeing you again.",
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 13,
                            height: 1.6,
                            color: _textGrey,
                          ),
                        ),
                        const SizedBox(height: 24),
                        // Action Icons
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.star, color: Colors.grey[400], size: 24),
                            const SizedBox(width: 24),
                            Icon(
                              Icons.refresh,
                              color: Colors.grey[400],
                              size: 24,
                            ),
                            const SizedBox(width: 24),
                            Icon(
                              Icons.share_outlined,
                              color: Colors.grey[400],
                              size: 24,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 20),

          // --- Bottom Notice Box ---
          CustomPaint(
            painter: DottedBorderPainter(color: _borderColor),
            child: Container(
              width: double.infinity,
              color: const Color(0xFFF8F9FA), // Very light grey background
              padding: const EdgeInsets.all(20.0),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(Icons.receipt_long_outlined, color: _darkNavy, size: 24),
                  const SizedBox(width: 16),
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
          ),
          const SizedBox(height: 40),
        ],
      ),
    );
  }

  // --- Helper Widgets ---

  Widget _buildInfoColumn(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 11,
            letterSpacing: 1.0,
            fontWeight: FontWeight.w600,
            color: _labelGrey,
          ),
        ),
        const SizedBox(height: 4),
        Text(value, style: TextStyle(fontSize: 14, color: _textGrey)),
      ],
    );
  }

  Widget _buildSectionLabel(String text) {
    return Text(
      text,
      style: TextStyle(
        fontSize: 11,
        letterSpacing: 1.2,
        fontWeight: FontWeight.w600,
        color: _labelGrey,
      ),
    );
  }

  Widget _buildAddressBlock({required String name, required String address}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          name,
          style: TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w600,
            color: _textDark,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          address,
          style: TextStyle(fontSize: 14, height: 1.6, color: _textGrey),
        ),
      ],
    );
  }

  Widget _buildSummaryRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              letterSpacing: 0.5,
              color: _textGrey,
            ),
          ),
          Text(
            value,
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w600,
              color: _darkNavy,
            ),
          ),
        ],
      ),
    );
  }

  // --- Custom Table for Products ---
  Widget _buildProductTable() {
    return Column(
      children: [
        // Table Header
        Row(
          children: [
            Expanded(flex: 4, child: _buildTableHeader("DESCRIPTION")),
            Expanded(
              flex: 1,
              child: _buildTableHeader("QTY", alignRight: true),
            ),
            Expanded(
              flex: 2,
              child: _buildTableHeader("UNIT PRICE", alignRight: true),
            ),
            Expanded(
              flex: 2,
              child: _buildTableHeader("TOTAL", alignRight: true),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Divider(color: _borderColor),
        const SizedBox(height: 12),

        // Table Rows
        _buildProductRow(
          image:
              'https://images.unsplash.com/photo-1620916566398-39f1143ab7be?auto=format&fit=crop&q=80&w=150',
          title: "Moroccan Argan Serum",
          subtitle: "100ml, High Performance",
          qty: "01",
          unitPrice: "₹280.00",
          total: "₹280.00",
        ),
        const SizedBox(height: 20),
        _buildProductRow(
          image:
              'https://images.unsplash.com/photo-1608248543803-ba4f8c70ae0b?auto=format&fit=crop&q=80&w=150',
          title: "Brightening Complex",
          subtitle: "60gm, Skin Lightening",
          qty: "02",
          unitPrice: "₹400.00",
          total: "₹800.00",
        ),
        const SizedBox(height: 20),
        _buildProductRow(
          image:
              'https://images.unsplash.com/photo-1556228578-0d85b1a4d571?auto=format&fit=crop&q=80&w=150',
          title: "Aloe Vera Moisturizer",
          subtitle: "100gm, Soothing Formula",
          qty: "01",
          unitPrice: "₹350.00",
          total: "₹350.00",
        ),
      ],
    );
  }

  Widget _buildTableHeader(String text, {bool alignRight = false}) {
    return Text(
      text,
      textAlign: alignRight ? TextAlign.right : TextAlign.left,
      style: TextStyle(
        fontSize: 11,
        letterSpacing: 0.8,
        fontWeight: FontWeight.w600,
        color: _labelGrey,
      ),
    );
  }

  Widget _buildProductRow({
    required String image,
    required String title,
    required String subtitle,
    required String qty,
    required String unitPrice,
    required String total,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Description Column
        Expanded(
          flex: 4,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Image
              Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(4),
                  color: const Color(0xFFF3F5F7),
                  image: DecorationImage(
                    image: NetworkImage(image),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              // Text
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: _textDark,
                        height: 1.2,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      subtitle,
                      style: TextStyle(fontSize: 11, color: _textGrey),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        // Qty Column
        Expanded(
          flex: 1,
          child: Text(
            qty,
            textAlign: TextAlign.right,
            style: TextStyle(fontSize: 14, color: _textDark),
          ),
        ),
        // Unit Price Column
        Expanded(
          flex: 2,
          child: Text(
            unitPrice,
            textAlign: TextAlign.right,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: _darkNavy,
            ),
          ),
        ),
        // Total Column
        Expanded(
          flex: 2,
          child: Text(
            total,
            textAlign: TextAlign.right,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: _darkNavy,
            ),
          ),
        ),
      ],
    );
  }
}

// ==========================================
// Custom Painter for Dotted/Dashed Border
// ==========================================
class DottedBorderPainter extends CustomPainter {
  final Color color;
  final double strokeWidth;
  final double gap;
  final double dashLength;

  DottedBorderPainter({
    this.color = Colors.grey,
    this.strokeWidth = 1.0,
    this.gap = 4.0,
    this.dashLength = 4.0,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke;

    final path = Path()..addRect(Rect.fromLTWH(0, 0, size.width, size.height));

    // Draw dashed path
    final dashPath = Path();
    double distance = 0.0;
    for (final pathMetric in path.computeMetrics()) {
      while (distance < pathMetric.length) {
        dashPath.addPath(
          pathMetric.extractPath(distance, distance + dashLength),
          Offset.zero,
        );
        distance += dashLength + gap;
      }
    }
    canvas.drawPath(dashPath, paint);
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}
