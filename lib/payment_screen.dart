import 'package:cutekaya/Screens/review_order_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:flutter_cashfree_pg_sdk/api/cferrorresponse/cferrorresponse.dart';
import 'package:flutter_cashfree_pg_sdk/api/cfpayment/cfdropcheckoutpayment.dart';
import 'package:flutter_cashfree_pg_sdk/api/cfpaymentgateway/cfpaymentgatewayservice.dart';
import 'package:flutter_cashfree_pg_sdk/api/cfsession/cfsession.dart';
import 'package:flutter_cashfree_pg_sdk/utils/cfenums.dart';

import '../product.dart';
import 'cashfree_service.dart';

class PaymentScreen extends StatefulWidget {
  final Product? product;

  final int? addressId;
  final String? addressTitle;
  final String? addressLine;
  final String? deliveryMethod;
  final String? paymentMethod;

  final double? subtotal;
  final double? shipping;
  final double? tax;
  final double? discount;
  final double? total;
  final String? couponCode;

  final double amount;

  const PaymentScreen({
    super.key,
    this.product,
    this.addressId,
    this.addressTitle,
    this.addressLine,
    this.deliveryMethod,
    this.paymentMethod,
    this.subtotal,
    this.shipping,
    this.tax,
    this.discount,
    this.total,
    this.couponCode,
    required this.amount,
  });

  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen>
    with WidgetsBindingObserver {
  final CFPaymentGatewayService _cfService = CFPaymentGatewayService();

  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();

  bool _loading = false;
  bool _checkingPayment = false;

  String? _currentOrderId;

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addObserver(this);
    _cfService.setCallback(_onPaymentSuccess, _onPaymentError);
  }

  void _restoreSystemUI() {
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);

    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        systemNavigationBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
        systemNavigationBarIconBrightness: Brightness.dark,
      ),
    );
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      _restoreSystemUI();
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    nameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    super.dispose();
  }

  Future<void> startPayment() async {
    if (nameController.text.trim().isEmpty ||
        emailController.text.trim().isEmpty ||
        phoneController.text.trim().isEmpty) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Please enter all details')));
      return;
    }

    if (widget.addressId == null || widget.addressId! <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Shipping address is missing')),
      );
      return;
    }

    if (widget.amount <= 0) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Invalid payment amount')));
      return;
    }

    setState(() => _loading = true);

    try {
      final result = await CashfreeService.createOrder(
        name: nameController.text.trim(),
        email: emailController.text.trim(),
        phone: phoneController.text.trim(),
        amount: widget.amount,
      );

      final orderId = result['order_id'].toString();
      final paymentSessionId = result['payment_session_id'].toString();

      if (orderId.isEmpty ||
          paymentSessionId.isEmpty ||
          orderId == 'null' ||
          paymentSessionId == 'null') {
        throw Exception('Invalid Cashfree order response');
      }

      _currentOrderId = orderId;

      final session = CFSessionBuilder()
          .setEnvironment(CFEnvironment.SANDBOX)
          .setOrderId(orderId)
          .setPaymentSessionId(paymentSessionId)
          .build();

      final payment = CFDropCheckoutPaymentBuilder()
          .setSession(session)
          .build();

      if (!mounted) return;

      setState(() => _loading = false);

      _cfService.doPayment(payment);
    } catch (e) {
      debugPrint('PAYMENT ERROR: $e');

      if (!mounted) return;

      setState(() => _loading = false);

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Payment Error: $e')));
    }
  }

  void _onPaymentSuccess(dynamic response) {
    debugPrint('CASHFREE SUCCESS: $response');
    verifyPayment();
  }

  void _onPaymentError(CFErrorResponse error, String orderId) {
    debugPrint('CASHFREE ERROR: ${error.getMessage()}');
    verifyPayment();
  }

  Future<void> verifyPayment() async {
    if (_currentOrderId == null || _checkingPayment) return;

    setState(() => _checkingPayment = true);

    try {
      final result = await CashfreeService.verifyPayment(_currentOrderId!);

      final paymentSuccess = result['payment_success'] == true;
      final orderStatus = result['order_status']?.toString() ?? '';

      if (!mounted) return;

      _restoreSystemUI();
      setState(() => _checkingPayment = false);

      if (paymentSuccess && orderStatus == 'PAID') {
        _showSuccessDialog();
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Payment is not completed. Status: $orderStatus'),
          ),
        );
      }
    } catch (e) {
      if (!mounted) return;

      _restoreSystemUI();
      setState(() => _checkingPayment = false);

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Verification Error: $e')));
    }
  }

  void _showSuccessDialog() {
    if (!mounted) return;

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Payment Successful'),
        content: Text(
          'Your payment of ₹${widget.amount.toStringAsFixed(2)} was successful.',
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(dialogContext);
              _restoreSystemUI();

              Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                  builder: (_) => ReviewOrderScreen(
                    product: widget.product,
                    addressTitle: widget.addressTitle,
                    addressLine: widget.addressLine,
                    deliveryMethod: widget.deliveryMethod,
                    paymentMethod: widget.paymentMethod ?? 'UPI / Net Banking',
                    subtotal: widget.subtotal,
                    shipping: widget.shipping,
                    tax: widget.tax,
                    discount: widget.discount,
                    couponCode: widget.couponCode,
                    total: widget.total ?? widget.amount,
                  ),
                ),
              );
            },
            child: const Text('OK'),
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
        title: const Text('Cashfree Payment'),
        backgroundColor: Colors.white,
        foregroundColor: const Color(0xFF131D31),
        elevation: 0,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),
              const Text(
                'Complete Your Payment',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              Text(
                'Amount: ₹${widget.amount.toStringAsFixed(2)}',
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                ),
              ),

              if ((widget.discount ?? 0) > 0) ...[
                const SizedBox(height: 8),
                Text(
                  'Coupon ${widget.couponCode} applied • Discount ₹${widget.discount!.toStringAsFixed(2)}',
                  style: const TextStyle(color: Colors.green),
                ),
              ],

              const SizedBox(height: 30),
              TextField(
                controller: nameController,
                decoration: const InputDecoration(
                  labelText: 'Full Name',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 18),
              TextField(
                controller: emailController,
                keyboardType: TextInputType.emailAddress,
                decoration: const InputDecoration(
                  labelText: 'Email',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 18),
              TextField(
                controller: phoneController,
                keyboardType: TextInputType.phone,
                maxLength: 10,
                decoration: const InputDecoration(
                  labelText: 'Mobile Number',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 25),

              SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton(
                  onPressed: _loading || _checkingPayment ? null : startPayment,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF131D31),
                    foregroundColor: Colors.white,
                  ),
                  child: _loading
                      ? const CircularProgressIndicator(color: Colors.white)
                      : const Text(
                          'PAY NOW',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            letterSpacing: 1.2,
                          ),
                        ),
                ),
              ),

              const SizedBox(height: 20),

              if (_checkingPayment)
                const Center(child: CircularProgressIndicator()),

              if (_currentOrderId != null && !_checkingPayment)
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton(
                    onPressed: verifyPayment,
                    child: const Text('VERIFY PAYMENT AGAIN'),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
