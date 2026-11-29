import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import '../product.dart';
import '../services/coupon_api.dart';
import 'payment_method_screen.dart';

class ShippingAddressScreen extends StatefulWidget {
  final Product? product;

  const ShippingAddressScreen({super.key, this.product});

  @override
  State<ShippingAddressScreen> createState() =>
      _ShippingAddressScreenState();
}

class _ShippingAddressScreenState extends State<ShippingAddressScreen> {
  static const String baseUrl =
      'http://10.223.145.201/cashfree_api/';

  final Color navy = const Color(0xFF131D31);
  final Color grey = const Color(0xFF6B7280);

  List<dynamic> addresses = [];
  int? selectedAddressId;

  String deliveryMethod = 'Standard Delivery';

  bool loading = true;
  bool applyingCoupon = false;

  final TextEditingController couponController = TextEditingController();

  String? couponCode;
  double couponDiscount = 0;

  double get subtotal {
    if (widget.product == null) return 0;

    final raw = widget.product!.price.replaceAll(RegExp(r'[^0-9.]'), '');
    return double.tryParse(raw) ?? 0;
  }

  double get shipping => deliveryMethod == 'Express Courier' ? 15 : 0;

  double get tax => subtotal * 0.05;

  double get total => (subtotal + shipping + tax - couponDiscount)
      .clamp(0, double.infinity)
      .toDouble();

  String formatPrice(double value) => '₹${value.toStringAsFixed(2)}';

  @override
  void initState() {
    super.initState();
    loadAddresses();
  }

  @override
  void dispose() {
    couponController.dispose();
    super.dispose();
  }

  Future<int?> getUserId() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getInt('user_id');
  }

  Future<void> loadAddresses() async {
    try {
      final userId = await getUserId();

      if (userId == null) {
        setState(() => loading = false);
        return;
      }

      final response = await http.get(
        Uri.parse('${baseUrl}get_addresses.php?user_id=$userId'),
      );

      final data = jsonDecode(response.body);

      if (data['success'] == true) {
        final list = data['data'] ?? data['addresses'] ?? [];

        setState(() {
          addresses = list;

          if (addresses.isNotEmpty) {
            final defaultAddress = addresses.firstWhere(
              (a) => a['is_default'].toString() == '1',
              orElse: () => addresses.first,
            );

            selectedAddressId =
                int.tryParse(defaultAddress['address_id'].toString());
          }
        });
      }
    } catch (e) {
      debugPrint('Address loading error: $e');
    }

    if (mounted) setState(() => loading = false);
  }

  Future<void> applyCoupon() async {
    final code = couponController.text.trim();

    if (code.isEmpty) {
      showMessage('Please enter coupon code.');
      return;
    }

    setState(() => applyingCoupon = true);

    try {
      final response = await CouponApi.validateCoupon(
        couponCode: code,
        subtotal: subtotal,
      );

      if (response['success'] == true) {
        setState(() {
          couponCode = response['coupon_code'].toString();
          couponDiscount =
              double.tryParse(response['discount'].toString()) ?? 0;
          couponController.text = couponCode!;
        });

        showMessage(response['message'] ?? 'Coupon applied successfully!');
      } else {
        removeCoupon(showSnack: false);
        showMessage(response['message'] ?? 'Invalid coupon.');
      }
    } catch (e) {
      showMessage('Unable to validate coupon. Check your connection.');
    }

    if (mounted) setState(() => applyingCoupon = false);
  }

  void removeCoupon({bool showSnack = true}) {
    setState(() {
      couponCode = null;
      couponDiscount = 0;
      couponController.clear();
    });

    if (showSnack) showMessage('Coupon removed.');
  }

  void showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  Future<void> addAddress() async {
    final result = await showDialog<Map<String, String>>(
      context: context,
      builder: (_) => const _AddAddressDialog(),
    );

    if (result == null) return;

    final userId = await getUserId();

    if (userId == null) {
      showMessage('Please login first.');
      return;
    }

    try {
      final response = await http.post(
        Uri.parse('${baseUrl}add_address.php'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'user_id': userId,
          'title': result['title'],
          'full_address': result['full_address'],
          'city': result['city'],
          'state': result['state'],
          'pincode': result['pincode'],
          'phone': result['phone'],
        }),
      );

      final data = jsonDecode(response.body);

      if (data['success'] == true) {
        showMessage('Address added successfully.');
        await loadAddresses();
      } else {
        showMessage(data['message'] ?? 'Unable to add address.');
      }
    } catch (e) {
      showMessage('Server connection failed.');
    }
  }

  void proceedToPayment() {
    if (selectedAddressId == null) {
      showMessage('Please select a shipping address.');
      return;
    }

    final address = addresses.firstWhere(
      (a) => int.tryParse(a['address_id'].toString()) == selectedAddressId,
    );

    final addressLine = [
      address['full_address'] ?? '',
      address['city'] ?? '',
      address['state'] ?? '',
      address['pincode'] ?? '',
    ].where((e) => e.toString().trim().isNotEmpty).join(', ');

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => PaymentMethodScreen(
          product: widget.product,
          addressId: selectedAddressId,
          addressTitle: address['title']?.toString(),
          addressLine: addressLine,
          deliveryMethod: deliveryMethod,
          subtotal: subtotal,
          shipping: shipping,
          tax: tax,
          discount: couponDiscount,
          couponCode: couponCode,
          total: total,
        ),
      ),
    );
  }

  Widget summaryRow(String label, double amount, {bool bold = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 7),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: TextStyle(color: bold ? navy : grey)),
          Text(
            formatPrice(amount),
            style: TextStyle(
              color: navy,
              fontWeight: bold ? FontWeight.bold : FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: Text('Shipping Address', style: TextStyle(color: navy)),
        iconTheme: IconThemeData(color: navy),
      ),
      body: loading
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('SELECT ADDRESS',
                      style: TextStyle(
                          color: navy,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 1.3)),
                  const SizedBox(height: 15),

                  if (addresses.isEmpty)
                    Text('No saved addresses found.', style: TextStyle(color: grey))
                  else
                    ...addresses.map((address) {
                      final id = int.tryParse(address['address_id'].toString());
                      final selected = id == selectedAddressId;

                      return GestureDetector(
                        onTap: () => setState(() => selectedAddressId = id),
                        child: Container(
                          margin: const EdgeInsets.only(bottom: 12),
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            border: Border.all(
                              color: selected ? navy : const Color(0xFFE5E7EB),
                              width: selected ? 1.5 : 1,
                            ),
                            borderRadius: BorderRadius.circular(7),
                          ),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Icon(
                                selected
                                    ? Icons.radio_button_checked
                                    : Icons.radio_button_off,
                                color: navy,
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(address['title'] ?? 'Address',
                                        style: TextStyle(
                                            fontWeight: FontWeight.bold,
                                            color: navy)),
                                    const SizedBox(height: 6),
                                    Text(
                                      '${address['full_address'] ?? ''}, ${address['city'] ?? ''}, ${address['state'] ?? ''} - ${address['pincode'] ?? ''}',
                                      style: TextStyle(color: grey, height: 1.5),
                                    ),
                                    if (address['phone'] != null)
                                      Text('Phone: ${address['phone']}',
                                          style: TextStyle(color: grey)),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    }),

                  OutlinedButton.icon(
                    onPressed: addAddress,
                    icon: const Icon(Icons.add),
                    label: const Text('ADD NEW ADDRESS'),
                  ),

                  const SizedBox(height: 28),
                  Text('DELIVERY METHOD',
                      style: TextStyle(
                          color: navy,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 1.3)),
                  const SizedBox(height: 12),

                  RadioListTile<String>(
                    value: 'Standard Delivery',
                    groupValue: deliveryMethod,
                    activeColor: navy,
                    title: const Text('Standard Delivery'),
                    subtitle: const Text('3-5 Business Days • Free'),
                    onChanged: (v) => setState(() => deliveryMethod = v!),
                  ),
                  RadioListTile<String>(
                    value: 'Express Courier',
                    groupValue: deliveryMethod,
                    activeColor: navy,
                    title: const Text('Express Courier'),
                    subtitle: const Text('Next Day Delivery • ₹15'),
                    onChanged: (v) => setState(() => deliveryMethod = v!),
                  ),

                  const SizedBox(height: 24),
                  Text('COUPON CODE',
                      style: TextStyle(
                          color: navy,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 1.3)),
                  const SizedBox(height: 10),

                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: couponController,
                          enabled: couponCode == null,
                          textCapitalization: TextCapitalization.characters,
                          decoration: InputDecoration(
                            hintText: 'Enter coupon code',
                            border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(6)),
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      ElevatedButton(
                        onPressed: applyingCoupon
                            ? null
                            : couponCode == null
                                ? applyCoupon
                                : () => removeCoupon(),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: navy,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(
                              horizontal: 18, vertical: 16),
                        ),
                        child: applyingCoupon
                            ? const SizedBox(
                                width: 18,
                                height: 18,
                                child: CircularProgressIndicator(
                                    strokeWidth: 2, color: Colors.white))
                            : Text(couponCode == null ? 'APPLY' : 'REMOVE'),
                      ),
                    ],
                  ),

                  if (couponCode != null) ...[
                    const SizedBox(height: 8),
                    Row(children: [
                      const Icon(Icons.check_circle, color: Colors.green, size: 18),
                      const SizedBox(width: 6),
                      Text('$couponCode applied',
                          style: const TextStyle(color: Colors.green)),
                    ]),
                  ],

                  const SizedBox(height: 28),
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF4F6FC),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Column(
                      children: [
                        summaryRow('Subtotal', subtotal),
                        summaryRow('Shipping', shipping),
                        summaryRow('Tax (5%)', tax),
                        if (couponDiscount > 0)
                          summaryRow('Coupon Discount', -couponDiscount),
                        const Divider(),
                        summaryRow('Total', total, bold: true),
                      ],
                    ),
                  ),

                  const SizedBox(height: 25),
                  SizedBox(
                    width: double.infinity,
                    height: 54,
                    child: ElevatedButton(
                      onPressed: proceedToPayment,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: navy,
                        foregroundColor: Colors.white,
                      ),
                      child: const Text('PROCEED TO PAYMENT'),
                    ),
                  ),
                ],
              ),
            ),
    );
  }
}

class _AddAddressDialog extends StatefulWidget {
  const _AddAddressDialog();

  @override
  State<_AddAddressDialog> createState() => _AddAddressDialogState();
}

class _AddAddressDialogState extends State<_AddAddressDialog> {
  final title = TextEditingController(text: 'Home');
  final address = TextEditingController();
  final city = TextEditingController();
  final state = TextEditingController();
  final pincode = TextEditingController();
  final phone = TextEditingController();

  @override
  void dispose() {
    title.dispose();
    address.dispose();
    city.dispose();
    state.dispose();
    pincode.dispose();
    phone.dispose();
    super.dispose();
  }

  Widget field(TextEditingController c, String label) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextField(
        controller: c,
        decoration: InputDecoration(
          labelText: label,
          border: const OutlineInputBorder(),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Add New Address'),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            field(title, 'Address Title'),
            field(address, 'Full Address'),
            field(city, 'City'),
            field(state, 'State'),
            field(pincode, 'Pincode'),
            field(phone, 'Phone'),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('CANCEL'),
        ),
        ElevatedButton(
          onPressed: () {
            if ([title, address, city, state, pincode, phone]
                .any((c) => c.text.trim().isEmpty)) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Please fill all fields')),
              );
              return;
            }

            Navigator.pop(context, {
              'title': title.text.trim(),
              'full_address': address.text.trim(),
              'city': city.text.trim(),
              'state': state.text.trim(),
              'pincode': pincode.text.trim(),
              'phone': phone.text.trim(),
            });
          },
          child: const Text('SAVE'),
        ),
      ],
    );
  }
}