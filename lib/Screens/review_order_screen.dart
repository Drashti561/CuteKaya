import 'package:flutter/material.dart';

import '../product.dart';
import 'receipt_screen.dart';

class ReviewOrderScreen extends StatelessWidget {
  final Product? product;
  final String? addressTitle;
  final String? addressLine;
  final String? deliveryMethod;
  final String? paymentMethod;

  final double? subtotal;
  final double? shipping;
  final double? tax;
  final double? discount;
  final String? couponCode;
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
    this.tax,
    this.discount,
    this.couponCode,
    this.total,
  });

  double get _subtotal {
    if (subtotal != null) return subtotal!;

    if (product == null) return 0;

    final raw = product!.price.replaceAll(RegExp(r'[^0-9.]'), '');
    return double.tryParse(raw) ?? 0;
  }

  double get _shipping => shipping ?? 0;
  double get _tax => tax ?? (_subtotal * 0.05);
  double get _discount => discount ?? 0;

  double get _total => total ?? (_subtotal + _shipping + _tax - _discount);

  String _price(double value) => '₹${value.toStringAsFixed(2)}';

  final Color darkNavy = const Color(0xFF131D31);
  final Color lightBackground = const Color(0xFFF4F6FC);
  final Color textGrey = const Color(0xFF6B7280);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          'Review Order',
          style: TextStyle(color: Color(0xFF131D31), fontFamily: 'Serif'),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Color(0xFF131D31)),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Order Confirmation',
              style: TextStyle(
                fontFamily: 'Serif',
                fontSize: 28,
                color: Color(0xFF131D31),
              ),
            ),
            const SizedBox(height: 20),

            // Product
            if (product != null)
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  border: Border.all(color: const Color(0xFFE5E7EB)),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  children: [
                    if (product!.image.isNotEmpty)
                      Image.network(
                        product!.image,
                        height: 90,
                        width: 90,
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) =>
                            const Icon(Icons.image, size: 70),
                      ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            product!.title,
                            style: TextStyle(
                              color: darkNavy,
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            product!.price,
                            style: TextStyle(color: textGrey),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

            const SizedBox(height: 22),

            // Address
            _sectionCard(
              title: 'Shipping Address',
              icon: Icons.location_on_outlined,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    addressTitle ?? 'Delivery Address',
                    style: TextStyle(
                      color: darkNavy,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    addressLine ?? 'Address not available',
                    style: TextStyle(color: textGrey, height: 1.5),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // Delivery
            _sectionCard(
              title: 'Delivery',
              icon: Icons.local_shipping_outlined,
              child: Text(
                deliveryMethod ?? 'Standard Delivery',
                style: TextStyle(color: darkNavy),
              ),
            ),

            const SizedBox(height: 16),

            // Payment
            _sectionCard(
              title: 'Payment Method',
              icon: Icons.payment_outlined,
              child: Text(
                paymentMethod ?? 'Not selected',
                style: TextStyle(color: darkNavy),
              ),
            ),

            const SizedBox(height: 24),

            // Summary
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: lightBackground,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Order Summary',
                    style: TextStyle(
                      color: darkNavy,
                      fontFamily: 'Serif',
                      fontSize: 22,
                    ),
                  ),
                  const SizedBox(height: 20),
                  _row('Subtotal', _price(_subtotal)),
                  const SizedBox(height: 12),
                  _row('Shipping', _shipping == 0 ? 'Free' : _price(_shipping)),
                  const SizedBox(height: 12),
                  _row('Tax (5%)', _price(_tax)),

                  if (_discount > 0) ...[
                    const SizedBox(height: 12),
                    _row(
                      'Coupon (${couponCode ?? ''})',
                      '-${_price(_discount)}',
                      valueColor: Colors.green,
                    ),
                  ],

                  const SizedBox(height: 16),
                  const Divider(),
                  const SizedBox(height: 16),
                  _row('Total', _price(_total), bold: true),
                ],
              ),
            ),

            const SizedBox(height: 30),

            SizedBox(
              width: double.infinity,
              height: 54,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => ReceiptScreen(
                        product: product,
                        paymentMethod: paymentMethod,
                        deliveryMethod: deliveryMethod,
                        subtotal: _subtotal,
                        shipping: _shipping,
                        tax: _tax,
                        discount: _discount,
                        couponCode: couponCode,
                        total: _total,
                      ),
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: darkNavy,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(5),
                  ),
                ),
                child: const Text(
                  'VIEW RECEIPT',
                  style: TextStyle(color: Colors.white, letterSpacing: 1),
                ),
              ),
            ),

            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  Widget _sectionCard({
    required String title,
    required IconData icon,
    required Widget child,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        border: Border.all(color: const Color(0xFFE5E7EB)),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: darkNavy, size: 20),
              const SizedBox(width: 10),
              Text(
                title,
                style: TextStyle(
                  color: darkNavy,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          child,
        ],
      ),
    );
  }

  Widget _row(
    String label,
    String value, {
    bool bold = false,
    Color? valueColor,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Text(
            label,
            style: TextStyle(
              color: bold ? darkNavy : textGrey,
              fontSize: bold ? 19 : 14,
              fontWeight: bold ? FontWeight.w600 : FontWeight.normal,
            ),
          ),
        ),
        Text(
          value,
          style: TextStyle(
            color: valueColor ?? darkNavy,
            fontSize: bold ? 19 : 14,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}
