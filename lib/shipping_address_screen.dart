import 'package:flutter/material.dart';
import 'payment_method_screen.dart';
import 'product.dart';

class ShippingAddressScreen extends StatefulWidget {
  final Product? product;

  const ShippingAddressScreen({super.key, this.product});

  @override
  State<ShippingAddressScreen> createState() => _ShippingAddressScreenState();
}

class _ShippingAddressScreenState extends State<ShippingAddressScreen> {
  int _selectedAddressIndex = 0;
  int _selectedDeliveryIndex = 0;

  final Color _darkNavy = const Color(0xFF131D31);
  final Color _textGrey = const Color(0xFF6B7280);
  final Color _borderColor = const Color(0xFFE5E7EB);
  final Color _summaryBgColor = const Color(0xFFF4F6FC);
  final Color _selectedBgColor = const Color(0xFFF4F6FC);
  final Color _complementaryGold = const Color(0xFFB8860B);

  // ==========================================
  // PRICE HELPERS
  // ==========================================
  double get _productPrice {
    if (widget.product == null) return 0;
    final raw = widget.product!.price.replaceAll(RegExp(r'[^0-9.]'), '');
    return double.tryParse(raw) ?? 0;
  }

  double get _shippingCost => _selectedDeliveryIndex == 1 ? 15.00 : 0.00;

  double get _vat => _productPrice * 0.05;

  double get _total => _productPrice + _shippingCost + _vat;

  String _formatPrice(double value) => '₹${value.toStringAsFixed(2)}';

  @override
  Widget build(BuildContext context) {
    // DEBUG
    debugPrint('===== SHIPPING SCREEN =====');
    debugPrint('product: ${widget.product?.title}');
    debugPrint('price: ${widget.product?.price}');
    debugPrint('_total: $_total');
    debugPrint('===========================');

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
          'Checkout',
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
            padding: const EdgeInsets.symmetric(horizontal: 20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 20),

                // --- Shipping Address Header ---
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      "Shipping Address",
                      style: TextStyle(
                        fontSize: 28,
                        fontFamily: 'Serif',
                        fontWeight: FontWeight.w400,
                        color: _darkNavy,
                      ),
                    ),
                    Text(
                      "Add New",
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: _darkNavy,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),

                _buildAddressOption(
                  index: 0,
                  title: "Primary Residence",
                  address:
                      "482 Botanical Gardens Way\nSuite 102, Chelsea\nLondon, SW3 4LZ\nUnited Kingdom",
                ),
                const SizedBox(height: 12),

                _buildAddressOption(
                  index: 1,
                  title: "Summer Home",
                  address: "12 Azure Coast Avenue\nMenton, 06500\nFrance",
                ),
                const SizedBox(height: 40),

                // --- Delivery Choice ---
                Text(
                  "Delivery Choice",
                  style: TextStyle(
                    fontSize: 26,
                    fontFamily: 'Serif',
                    fontWeight: FontWeight.w400,
                    color: _darkNavy,
                  ),
                ),
                const SizedBox(height: 20),

                _buildDeliveryOption(
                  index: 0,
                  title: "Complimentary",
                  subtitle: "Standard Delivery",
                  detail: "3-5 Business Days",
                  isSelected: _selectedDeliveryIndex == 0,
                ),
                const SizedBox(height: 12),

                _buildDeliveryOption(
                  index: 1,
                  title: "₹15.00",
                  subtitle: "Express Courier",
                  detail: "Next Day Delivery",
                  isSelected: _selectedDeliveryIndex == 1,
                ),
                const SizedBox(height: 40),

                // --- Order Summary ---
                _buildOrderSummaryCard(),
                const SizedBox(height: 40),

                // --- Footer Links ---
                Center(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _buildFooterLink("Privacy"),
                      const SizedBox(width: 24),
                      _buildFooterLink("Shipping Info"),
                      const SizedBox(width: 24),
                      _buildFooterLink("Returns"),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                Center(
                  child: Text(
                    "© 2024 Cutekaya Cosmetics. All Rights Reserved.",
                    style: TextStyle(fontSize: 12, color: _textGrey),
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
  // Address Option
  // ==========================================
  Widget _buildAddressOption({
    required int index,
    required String title,
    required String address,
  }) {
    bool isSelected = _selectedAddressIndex == index;

    return GestureDetector(
      onTap: () => setState(() => _selectedAddressIndex = index),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: isSelected ? _selectedBgColor : Colors.white,
          border: Border.all(
            color: isSelected ? _darkNavy.withOpacity(0.3) : _borderColor,
            width: isSelected ? 1.5 : 1.0,
          ),
          borderRadius: BorderRadius.circular(4),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: _darkNavy,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    address,
                    style: TextStyle(
                      fontSize: 14,
                      height: 1.6,
                      color: isSelected ? _darkNavy : _textGrey,
                    ),
                  ),
                ],
              ),
            ),
            if (isSelected)
              Icon(Icons.check_circle, color: _darkNavy, size: 24)
            else
              Container(
                width: 24,
                height: 24,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: _borderColor, width: 1.5),
                ),
              ),
          ],
        ),
      ),
    );
  }

  // ==========================================
  // Delivery Option
  // ==========================================
  Widget _buildDeliveryOption({
    required int index,
    required String title,
    required String subtitle,
    required String detail,
    required bool isSelected,
  }) {
    return GestureDetector(
      onTap: () => setState(() => _selectedDeliveryIndex = index),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: isSelected ? _selectedBgColor : Colors.white,
          border: Border.all(
            color: isSelected ? _darkNavy.withOpacity(0.3) : _borderColor,
            width: isSelected ? 1.5 : 1.0,
          ),
          borderRadius: BorderRadius.circular(4),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (title.isNotEmpty) ...[
                    Text(
                      title,
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w500,
                        color: _darkNavy,
                      ),
                    ),
                    const SizedBox(height: 4),
                  ],
                  Text(
                    subtitle,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: _darkNavy,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    detail,
                    style: TextStyle(fontSize: 13, color: _textGrey),
                  ),
                ],
              ),
            ),
            if (isSelected)
              Icon(Icons.check_circle, color: _darkNavy, size: 24)
            else
              Container(
                width: 24,
                height: 24,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: _borderColor, width: 1.5),
                ),
              ),
          ],
        ),
      ),
    );
  }

  // ==========================================
  // Order Summary Card
  // ==========================================
  Widget _buildOrderSummaryCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24.0),
      decoration: BoxDecoration(
        color: _summaryBgColor,
        borderRadius: BorderRadius.circular(4),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Order Summary",
            style: TextStyle(
              fontSize: 22,
              fontFamily: 'Serif',
              fontWeight: FontWeight.w400,
              color: _darkNavy,
            ),
          ),
          const SizedBox(height: 24),
          Divider(color: _borderColor),
          const SizedBox(height: 20),

          // Product row
          if (widget.product != null)
            _buildProductRow(
              imagePath: widget.product!.image,
              title: widget.product!.title.toUpperCase(),
              subtitle: "50ml • Qty: 1",
              price: widget.product!.price,
            )
          else
            Text(
              "No product selected",
              style: TextStyle(fontSize: 14, color: _textGrey),
            ),

          const SizedBox(height: 20),
          Divider(color: _borderColor),
          const SizedBox(height: 20),

          // Summary
          _buildSummaryRow("Subtotal", _formatPrice(_productPrice)),
          const SizedBox(height: 12),
          _buildSummaryRow(
            "Shipping",
            _shippingCost == 0 ? "Complimentary" : _formatPrice(_shippingCost),
            valueColor: _shippingCost == 0 ? _complementaryGold : null,
          ),
          const SizedBox(height: 12),
          _buildSummaryRow("VAT (Included)", _formatPrice(_vat)),
          const SizedBox(height: 16),
          Divider(color: _borderColor),
          const SizedBox(height: 16),

          // Total
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Total",
                style: TextStyle(
                  fontSize: 22,
                  fontFamily: 'Serif',
                  fontWeight: FontWeight.w400,
                  color: _darkNavy,
                ),
              ),
              Text(
                _formatPrice(_total),
                style: TextStyle(
                  fontSize: 22,
                  fontFamily: 'Serif',
                  fontWeight: FontWeight.w600,
                  color: _darkNavy,
                ),
              ),
            ],
          ),
          const SizedBox(height: 30),

          // ============ PROCEED TO PAYMENT ============
          SizedBox(
            width: double.infinity,
            height: 55,
            child: ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => PaymentMethodScreen(
                      product: widget.product, // product pass
                      total: _total, // total pass ← IMPORTANT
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
                "PROCEED TO PAYMENT",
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

          Center(
            child: Text(
              "By placing your order, you agree to our Terms\n& Privacy Policy.",
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 12, height: 1.5, color: _textGrey),
            ),
          ),
          const SizedBox(height: 24),

          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _buildBadge(Icons.eco_outlined, "VEGAN"),
              const SizedBox(width: 30),
              _buildBadge(Icons.local_florist_outlined, "ORGANIC"),
              const SizedBox(width: 30),
              _buildBadge(Icons.recycling, "RECYCLABLE"),
            ],
          ),
        ],
      ),
    );
  }

  // ==========================================
  // Product Row
  // ==========================================
  Widget _buildProductRow({
    required String imagePath,
    required String title,
    required String subtitle,
    String? price,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 60,
          height: 60,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(4),
            color: Colors.white,
          ),
          clipBehavior: Clip.antiAlias,
          child: Image.asset(
            imagePath,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) => Container(
              color: const Color(0xFFF1F1F5),
              child: const Icon(
                Icons.image_outlined,
                color: Colors.grey,
                size: 22,
              ),
            ),
          ),
        ),
        const SizedBox(width: 16),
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
                  height: 1.2,
                ),
              ),
              const SizedBox(height: 4),
              Text(subtitle, style: TextStyle(fontSize: 13, color: _textGrey)),
              if (price != null) ...[
                const SizedBox(height: 4),
                Text(
                  price,
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: _darkNavy,
                  ),
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildSummaryRow(String label, String value, {Color? valueColor}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: TextStyle(fontSize: 15, color: _textGrey)),
        Text(
          value,
          style: TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w600,
            color: valueColor ?? _darkNavy,
          ),
        ),
      ],
    );
  }

  Widget _buildBadge(IconData icon, String label) {
    return Column(
      children: [
        Icon(icon, size: 20, color: _textGrey),
        const SizedBox(height: 6),
        Text(
          label,
          style: TextStyle(fontSize: 9, letterSpacing: 0.5, color: _textGrey),
        ),
      ],
    );
  }

  Widget _buildFooterLink(String text) {
    return Text(text, style: TextStyle(fontSize: 13, color: _textGrey));
  }
}
