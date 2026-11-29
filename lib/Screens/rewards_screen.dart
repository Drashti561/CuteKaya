import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:http/http.dart' as http;

class RewardsScreen extends StatefulWidget {
  const RewardsScreen({super.key});

  @override
  State<RewardsScreen> createState() => _RewardsScreenState();
}

class _RewardsScreenState extends State<RewardsScreen> {
  static const String apiUrl = 'http://10.223.145.201/cashfree_api/rewards.php';

  bool isLoading = true;
  String? errorMessage;
  List<dynamic> rewards = [];

  @override
  void initState() {
    super.initState();
    fetchRewards();
  }

  // FETCH ALL ADMIN COUPONS
  Future<void> fetchRewards() async {
    if (!mounted) return;

    setState(() {
      isLoading = true;
      errorMessage = null;
    });

    try {
      final response = await http
          .get(Uri.parse(apiUrl))
          .timeout(const Duration(seconds: 15));

      if (!mounted) return;

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);

        if (data['success'] == true) {
          setState(() {
            rewards = data['rewards'] ?? [];
            isLoading = false;
          });
        } else {
          setState(() {
            errorMessage = data['message'] ?? 'Unable to load rewards.';
            isLoading = false;
          });
        }
      } else {
        setState(() {
          errorMessage = 'Server error: ${response.statusCode}';
          isLoading = false;
        });
      }
    } catch (e) {
      if (!mounted) return;

      setState(() {
        errorMessage = 'Please check your internet connection.';
        isLoading = false;
      });
    }
  }

  // DISCOUNT TEXT
  String getDiscountText(dynamic reward) {
    final type = reward['discount_type'];
    final value = double.tryParse('${reward['discount_value']}') ?? 0;

    if (type == 'percentage') {
      return '${value.toStringAsFixed(value % 1 == 0 ? 0 : 2)}% OFF';
    }

    return '₹${value.toStringAsFixed(value % 1 == 0 ? 0 : 2)} OFF';
  }

  // REWARD DESCRIPTION
  String getDescription(dynamic reward) {
    final type = reward['discount_type'];
    final value = double.tryParse('${reward['discount_value']}') ?? 0;
    final minimum = double.tryParse('${reward['min_order_amount']}') ?? 0;
    final maxDiscount = reward['max_discount'];

    final minText = minimum.toStringAsFixed(minimum % 1 == 0 ? 0 : 2);

    if (type == 'percentage') {
      if (maxDiscount != null) {
        final max = double.tryParse('$maxDiscount') ?? 0;
        return 'Get ${value.toStringAsFixed(value % 1 == 0 ? 0 : 2)}% off on orders above ₹$minText. Maximum discount ₹${max.toStringAsFixed(max % 1 == 0 ? 0 : 2)}.';
      }

      return 'Get ${value.toStringAsFixed(value % 1 == 0 ? 0 : 2)}% off on orders above ₹$minText.';
    }

    return 'Save ₹${value.toStringAsFixed(value % 1 == 0 ? 0 : 2)} on orders above ₹$minText.';
  }

  // COPY COUPON
  Future<void> copyCoupon(String code) async {
    await Clipboard.setData(ClipboardData(text: code));

    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Coupon code $code copied!'),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  // COUPON CARD
  Widget rewardCard(dynamic reward) {
    final code = reward['coupon_code']?.toString() ?? '';
    final discount = getDiscountText(reward);
    final description = getDescription(reward);

    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 18),
      padding: const EdgeInsets.fromLTRB(20, 24, 20, 18),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFFF5F7F9), Color(0xFFF1F4F7), Color(0xFFF8F9FA)],
        ),
      ),
      child: Stack(
        children: [
          Positioned(
            top: 8,
            right: 0,
            child: Icon(
              Icons.spa_outlined,
              size: 70,
              color: Colors.white.withOpacity(0.35),
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  border: Border.all(color: const Color(0xFFCFD8E5)),
                ),
                child: const Text(
                  'EXCLUSIVE OFFER',
                  style: TextStyle(
                    fontSize: 9,
                    letterSpacing: 1,
                    color: Color(0xFF354256),
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),

              const SizedBox(height: 22),

              Text(
                discount,
                style: const TextStyle(
                  fontFamily: 'Georgia',
                  fontSize: 26,
                  height: 1.3,
                  color: Color(0xFF263348),
                ),
              ),

              const SizedBox(height: 12),

              Text(
                description,
                style: const TextStyle(
                  fontSize: 12,
                  height: 1.55,
                  color: Color(0xFF718198),
                ),
              ),

              const SizedBox(height: 24),

              // COUPON CODE COPY BUTTON
              GestureDetector(
                onTap: () => copyCoupon(code),
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  decoration: const BoxDecoration(color: Color(0xFF131C30)),
                  child: Center(
                    child: Text(
                      'COUPON CODE: $code  |  COPY',
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 11,
                        letterSpacing: 1.3,
                        fontWeight: FontWeight.w500,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // EMPTY REWARDS
  Widget emptyRewards() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(25),
      decoration: BoxDecoration(
        color: const Color(0xFFF5F7F9),
        borderRadius: BorderRadius.circular(12),
      ),
      child: const Column(
        children: [
          Icon(
            Icons.card_giftcard_outlined,
            size: 40,
            color: Color(0xFF9EACC1),
          ),
          SizedBox(height: 12),
          Text(
            'No Rewards Available',
            style: TextStyle(fontSize: 15, color: Color(0xFF718198)),
          ),
          SizedBox(height: 6),
          Text(
            'New offers will appear here soon.',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 12, color: Color(0xFF9EACC1)),
          ),
        ],
      ),
    );
  }

  // ERROR BOX
  Widget errorBox() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: const Color(0xFFF5F7F9),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          const Icon(Icons.error_outline, color: Color(0xFF718198), size: 30),
          const SizedBox(height: 10),
          Text(
            errorMessage ?? 'Unable to load rewards.',
            textAlign: TextAlign.center,
            style: const TextStyle(color: Color(0xFF718198), fontSize: 13),
          ),
          const SizedBox(height: 12),
          ElevatedButton(
            onPressed: fetchRewards,
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF172033),
            ),
            child: const Text('Retry', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: RefreshIndicator(
        onRefresh: fetchRewards,
        color: const Color(0xFF172033),
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // HEADER
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 28, 20, 0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'MEMBER PRIVILEGES',
                      style: TextStyle(
                        fontSize: 9,
                        letterSpacing: 2.5,
                        fontWeight: FontWeight.w500,
                        color: Color(0xFF9EACC1),
                      ),
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      'Exclusive\nRewards',
                      style: TextStyle(
                        fontFamily: 'Georgia',
                        fontSize: 32,
                        height: 1.05,
                        fontWeight: FontWeight.w400,
                        color: Color(0xFF151D30),
                      ),
                    ),
                    const SizedBox(height: 18),
                    Container(
                      width: 65,
                      height: 1.3,
                      color: const Color(0xFFCFD8E5),
                    ),
                    const SizedBox(height: 20),
                    const Text(
                      'Discover exclusive offers and rewards created just for you.',
                      style: TextStyle(
                        fontSize: 12,
                        height: 1.6,
                        color: Color(0xFF718198),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 28),

              // REWARDS SECTION
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 18),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Available Rewards',
                      style: TextStyle(
                        fontFamily: 'Georgia',
                        fontSize: 24,
                        color: Color(0xFF172033),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      isLoading
                          ? 'Loading offers...'
                          : '${rewards.length} offers available',
                      style: const TextStyle(
                        fontSize: 12,
                        color: Color(0xFF718198),
                      ),
                    ),
                    const SizedBox(height: 18),

                    // LOADING
                    if (isLoading)
                      const Center(
                        child: Padding(
                          padding: EdgeInsets.all(30),
                          child: CircularProgressIndicator(
                            color: Color(0xFF172033),
                          ),
                        ),
                      )
                    // ERROR
                    else if (errorMessage != null)
                      errorBox()
                    // EMPTY
                    else if (rewards.isEmpty)
                      emptyRewards()
                    // ALL ADMIN REWARDS
                    else
                      ...rewards.map((reward) => rewardCard(reward)),
                  ],
                ),
              ),

              const SizedBox(height: 25),
            ],
          ),
        ),
      ),
    );
  }
}
