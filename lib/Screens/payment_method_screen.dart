import 'package:flutter/material.dart';

import '../product.dart';
import 'review_order_screen.dart';
import '../payment_screen.dart';

class PaymentMethodScreen extends StatefulWidget {
  final Product? product;

  final int? addressId;
  final String? addressTitle;
  final String? addressLine;
  final String? deliveryMethod;

  final double? subtotal;
  final double? shipping;
  final double? tax;
  final double? discount;
  final double? total;
  final String? couponCode;

  const PaymentMethodScreen({
    super.key,
    this.product,
    this.addressId,
    this.addressTitle,
    this.addressLine,
    this.deliveryMethod,
    this.subtotal,
    this.shipping,
    this.tax,
    this.discount,
    this.total,
    this.couponCode,
  });

  @override
  State<PaymentMethodScreen> createState() => _PaymentMethodScreenState();
}

class _PaymentMethodScreenState extends State<PaymentMethodScreen> {
  int _selectedMethod = 0;

  final Color _darkNavy = const Color(0xFF131D31);
  final Color _textGrey = const Color(0xFF6B7280);
  final Color _borderColor = const Color(0xFFE5E7EB);
  final Color _summaryBgColor = const Color(0xFFF4F6FC);

  String _formatPrice(double value) => '₹${value.toStringAsFixed(2)}';

  double get _subtotal {
    if (widget.subtotal != null) return widget.subtotal!;
    if (widget.product == null) return 0;

    final raw = widget.product!.price.replaceAll(RegExp(r'[^0-9.]'), '');
    return double.tryParse(raw) ?? 0;
  }

  double get _shipping => widget.shipping ?? 0;
  double get _tax => widget.tax ?? (_subtotal * 0.05);
  double get _discount => widget.discount ?? 0;

  double get _totalAmount =>
      widget.total ?? (_subtotal + _shipping + _tax - _discount);

  void _handlePayNow() {
    if (widget.addressId == null || widget.addressId! <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Shipping address is missing.')),
      );
      return;
    }

    if (_selectedMethod == 0) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => PaymentScreen(
            amount: _totalAmount,
            product: widget.product,
            addressId: widget.addressId,
            addressTitle: widget.addressTitle,
            addressLine: widget.addressLine,
            deliveryMethod: widget.deliveryMethod,
            paymentMethod: 'UPI / Net Banking',
            subtotal: _subtotal,
            shipping: _shipping,
            tax: _tax,
            discount: _discount,
            couponCode: widget.couponCode,
            total: _totalAmount,
          ),
        ),
      );
    } else {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => ReviewOrderScreen(
            product: widget.product,
            addressTitle: widget.addressTitle,
            addressLine: widget.addressLine,
            deliveryMethod: widget.deliveryMethod,
            paymentMethod: 'Cash on Delivery',
            subtotal: _subtotal,
            shipping: _shipping,
            tax: _tax,
            discount: _discount,
            couponCode: widget.couponCode,
            total: _totalAmount,
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        scrolledUnderElevation: 0,
        automaticallyImplyLeading: false,
        titleSpacing: 0,
        title: Row(
          children: [
            IconButton(
              icon: const Icon(
                Icons.arrow_back,
                color: Color(0xFF1B233D),
                size: 22,
              ),
              onPressed: () => Navigator.pop(context),
            ),
            Image.asset(
              'assets/images/logo.png',
              height: 30,
              width: 30,
              fit: BoxFit.contain,
              errorBuilder: (_, __, ___) =>
                  const Icon(Icons.spa, color: Color(0xFF1B233D)),
            ),
            const Expanded(
              child: Center(
                child: Text(
                  'CuteKaya',
                  style: TextStyle(
                    color: Color(0xFF1B233D),
                    fontWeight: FontWeight.w600,
                    fontSize: 20,
                    fontFamily: 'Serif',
                  ),
                ),
              ),
            ),
            const Icon(Icons.shopping_bag_outlined, color: Color(0xFF1B233D)),
            const SizedBox(width: 12),
          ],
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),
              Text(
                "Select Payment\nMethod",
                style: TextStyle(
                  fontSize: 34,
                  height: 1.1,
                  fontFamily: 'Serif',
                  color: _darkNavy,
                ),
              ),
              const SizedBox(height: 16),
              Text(
                "Choose how you'd like to pay for your botanical essentials.",
                style: TextStyle(fontSize: 15, height: 1.5, color: _textGrey),
              ),
              const SizedBox(height: 30),

              _buildPaymentOption(
                0,
                "UPI / Net Banking",
                "Google Pay, PhonePe, All Major Banks",
                Icons.account_balance_outlined,
              ),
              const SizedBox(height: 16),
              _buildPaymentOption(
                1,
                "Cash on Delivery",
                "Pay with cash upon delivery",
                Icons.local_shipping_outlined,
              ),

              const SizedBox(height: 35),
              _buildPaymentSummary(),
              const SizedBox(height: 30),

              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  onPressed: _handlePayNow,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: _darkNavy,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                  child: Text(
                    _selectedMethod == 0 ? "PAY NOW" : "PLACE ORDER",
                    style: const TextStyle(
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
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 1,
        onTap: (_) {},
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.white,
        elevation: 0,
        selectedItemColor: const Color(0xFF192038),
        unselectedItemColor: const Color(0xFF9E9DAA),
        selectedFontSize: 9,
        unselectedFontSize: 9,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            label: 'HOME',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: 'SHOP'),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite_outline),
            label: 'WISHLIST',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            label: 'ACCOUNT',
          ),
        ],
      ),
    );
  }

  Widget _buildPaymentOption(
    int index,
    String title,
    String subtitle,
    IconData icon,
  ) {
    final isSelected = _selectedMethod == index;

    return GestureDetector(
      onTap: () => setState(() => _selectedMethod = index),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
        decoration: BoxDecoration(
          color: const Color(0xFFF8F9FA),
          borderRadius: BorderRadius.circular(6),
          border: Border.all(
            color: isSelected ? _darkNavy : _borderColor,
            width: isSelected ? 1.5 : 1,
          ),
        ),
        child: Row(
          children: [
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
            Icon(icon, color: Colors.grey[500], size: 24),
          ],
        ),
      ),
    );
  }

  Widget _buildPaymentSummary() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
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
              fontSize: 22,
              fontFamily: 'Serif',
              color: _darkNavy,
            ),
          ),
          const SizedBox(height: 24),
          _buildSummaryRow("Subtotal", _formatPrice(_subtotal)),
          const SizedBox(height: 12),
          _buildSummaryRow(
            "Shipping",
            _shipping == 0 ? "Free" : _formatPrice(_shipping),
          ),
          const SizedBox(height: 12),
          _buildSummaryRow("Tax (5%)", _formatPrice(_tax)),
          if (_discount > 0) ...[
            const SizedBox(height: 12),
            _buildSummaryRow(
              "Coupon (${widget.couponCode ?? ''})",
              "-${_formatPrice(_discount)}",
              valueColor: Colors.green,
            ),
          ],
          const SizedBox(height: 16),
          Divider(color: _borderColor),
          const SizedBox(height: 16),
          _buildSummaryRow("Total", _formatPrice(_totalAmount), isBold: true),
        ],
      ),
    );
  }

  Widget _buildSummaryRow(
    String label,
    String value, {
    bool isBold = false,
    Color? valueColor,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: isBold ? 20 : 15,
            fontFamily: isBold ? 'Serif' : null,
            color: isBold ? _darkNavy : _textGrey,
          ),
        ),
        Text(
          value,
          style: TextStyle(
            fontSize: isBold ? 20 : 15,
            fontWeight: FontWeight.w600,
            color: valueColor ?? _darkNavy,
          ),
        ),
      ],
    );
  }
}
