import 'package:flutter/material.dart';
import '../product.dart';
import '../home.dart';

class ReceiptScreen extends StatelessWidget {
  final Product? product;
  final String? paymentMethod;
  final String? deliveryMethod;

  final double? subtotal;
  final double? shipping;
  final double? tax;
  final double? discount;
  final double? total;
  final String? couponCode;

  const ReceiptScreen({
    super.key,
    this.product,
    this.paymentMethod,
    this.deliveryMethod,
    this.subtotal,
    this.shipping,
    this.tax,
    this.discount,
    this.total,
    this.couponCode,
  });

  final Color navy = const Color(0xFF131D31);
  final Color grey = const Color(0xFF6B7280);
  final Color bg = const Color(0xFFF4F6FC);

  String formatPrice(double value) => '₹${value.toStringAsFixed(2)}';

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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        foregroundColor: navy,
        title: const Text('Order Receipt'),
        centerTitle: true,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 20),

              Container(
                width: 75,
                height: 75,
                decoration: const BoxDecoration(
                  color: Color(0xFFE9F7EE),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.check_circle,
                  color: Colors.green,
                  size: 48,
                ),
              ),

              const SizedBox(height: 18),

              Text(
                'Order Summary',
                style: TextStyle(
                  fontSize: 27,
                  fontFamily: 'Serif',
                  color: navy,
                ),
              ),

              const SizedBox(height: 8),

              Text(
                'Thank you for shopping with CuteKaya!',
                textAlign: TextAlign.center,
                style: TextStyle(color: grey, fontSize: 14),
              ),

              const SizedBox(height: 28),

              if (product != null)
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    border: Border.all(color: const Color(0xFFE5E7EB)),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    children: [
                      Container(
                        height: 75,
                        width: 75,
                        decoration: BoxDecoration(
                          color: const Color(0xFFF7F8FA),
                          borderRadius: BorderRadius.circular(5),
                        ),
                        clipBehavior: Clip.antiAlias,
                        child: Image.asset(
                          product!.image,
                          fit: BoxFit.cover,
                          errorBuilder: (_, __, ___) =>
                              const Icon(Icons.image_outlined),
                        ),
                      ),
                      const SizedBox(width: 15),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              product!.title,
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: navy,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              'Qty: 1 • 50ml',
                              style: TextStyle(color: grey, fontSize: 12),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              product!.price,
                              style: TextStyle(
                                color: navy,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

              const SizedBox(height: 24),

              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(22),
                decoration: BoxDecoration(
                  color: bg,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Payment Details',
                      style: TextStyle(
                        fontSize: 20,
                        fontFamily: 'Serif',
                        color: navy,
                      ),
                    ),
                    const SizedBox(height: 20),

                    _row('Subtotal', formatPrice(_subtotal)),
                    const SizedBox(height: 12),

                    _row(
                      'Shipping',
                      _shipping == 0 ? 'Free' : formatPrice(_shipping),
                    ),
                    const SizedBox(height: 12),

                    _row('Tax (5%)', formatPrice(_tax)),

                    if (_discount > 0) ...[
                      const SizedBox(height: 12),
                      _row(
                        'Coupon (${couponCode ?? ''})',
                        '-${formatPrice(_discount)}',
                        valueColor: Colors.green,
                      ),
                    ],

                    const SizedBox(height: 16),
                    const Divider(),
                    const SizedBox(height: 16),

                    _row('Total Paid', formatPrice(_total), bold: true),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              _info('Payment Method', paymentMethod ?? 'Not specified'),
              const SizedBox(height: 12),
              _info('Delivery Method', deliveryMethod ?? 'Standard Delivery'),

              const SizedBox(height: 30),

              SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const HomeScreen(),
                      ),
                      (route) => false,
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: navy,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(5),
                    ),
                  ),
                  child: const Text(
                    'CONTINUE SHOPPING',
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      letterSpacing: 1.1,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 30),
            ],
          ),
        ),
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
        Text(
          label,
          style: TextStyle(color: grey, fontSize: bold ? 17 : 14),
        ),
        Text(
          value,
          style: TextStyle(
            color: valueColor ?? navy,
            fontWeight: FontWeight.w600,
            fontSize: bold ? 20 : 14,
          ),
        ),
      ],
    );
  }

  Widget _info(String title, String value) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        border: Border.all(color: const Color(0xFFE5E7EB)),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title.toUpperCase(),
            style: TextStyle(
              color: grey,
              fontSize: 10,
              letterSpacing: 1.2,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            value,
            style: TextStyle(
              color: navy,
              fontWeight: FontWeight.w600,
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }
}
