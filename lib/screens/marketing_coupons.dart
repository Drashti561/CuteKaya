import 'package:flutter/material.dart';

class MarketingCouponsPage extends StatelessWidget {
  const MarketingCouponsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F8FA),
      body: SafeArea(
        child: Column(
          children: [
            _buildAppBar(),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 100),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Marketing & Coupons',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF0A1F33),
                      ),
                    ),
                    const SizedBox(height: 6),
                    const Text(
                      'Manage rewards and campaign performance.',
                      style: TextStyle(
                        fontSize: 13,
                        color: Color(0xFF7A8A9A),
                      ),
                    ),
                    const SizedBox(height: 20),

                    // 🔹 STATS ROW
                    Row(
                      children: [
                        Expanded(
                          child: _buildStatCard(
                            // ✅ CASH/MONEY ICON (Image 2)
                            icon: Icons.payments_outlined,
                            badgeText: '+12%',
                            badgeColor: const Color(0xFF4CAF50),
                            label: 'TOTAL REDEEMED',
                            value: '1,284',
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: _buildStatCard(
                            // ✅ CASH/MONEY ICON (Image 2)
                            icon: Icons.payments_outlined,
                            badgeText: 'Steady',
                            badgeColor: const Color(0xFF7A8A9A),
                            label: 'REVENUE',
                            value: '42.1k',
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 16),
                    _buildVelocityChart(),
                    const SizedBox(height: 24),

                    Row(
                      children: const [
                        Text(
                          'Active Coupons',
                          style: TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF0A1F33),
                          ),
                        ),
                        Spacer(),
                        Text(
                          'View History',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: Color(0xFF4CAF50),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 14),

                    _buildCouponCard(
                      code: 'SUMMER24',
                      type: 'Percentage Discount',
                      value: '20% OFF',
                      expires: '31 Aug 2024',
                      status: 'Active',
                      statusColor: const Color(0xFF4CAF50),
                      dateLabel: 'EXPIRES',
                    ),
                    const SizedBox(height: 12),
                    _buildCouponCard(
                      code: 'WELCOME50',
                      type: 'Fixed Amount',
                      value: '50% OFF',
                      expires: '15 Dec 2024',
                      status: 'Active',
                      statusColor: const Color(0xFF4CAF50),
                      dateLabel: 'EXPIRES',
                    ),
                    const SizedBox(height: 12),
                    _buildCouponCard(
                      code: 'FLASH10',
                      type: 'Fixed Amount',
                      value: '10% OFF',
                      expires: '01 Jan 2024',
                      status: 'Scheduled',
                      statusColor: const Color(0xFF9E9E9E),
                      dateLabel: 'STARTS',
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        backgroundColor: const Color(0xFF0A1F33),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        child: const Icon(Icons.add, color: Colors.white),
      ),

      bottomNavigationBar: _buildBottomNav(),
    );
  }

  Widget _buildAppBar() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      color: Colors.white,
      child: Row(
        children: [
          const Icon(Icons.menu, color: Color(0xFF0A1F33), size: 24),
          const SizedBox(width: 12),
          Container(
            height: 32,
            width: 32,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(6),
              child: Image.asset(
                'assets/CuteKaya_Logo.jpeg',
                fit: BoxFit.cover,
                errorBuilder: (c, e, s) => Container(
                  color: const Color(0xFF0A1F33),
                  child: const Icon(Icons.spa,
                      color: Colors.white, size: 16),
                ),
              ),
            ),
          ),
          const SizedBox(width: 10),
          const Text(
            'CuteKaya',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Color(0xFF0A1F33),
            ),
          ),
          const Spacer(),
          const Icon(Icons.notifications_none,
              color: Color(0xFF0A1F33), size: 24),
          const SizedBox(width: 14),
          const Icon(Icons.search, color: Color(0xFF0A1F33), size: 24),
        ],
      ),
    );
  }

  Widget _buildStatCard({
    required IconData icon,
    required String badgeText,
    required Color badgeColor,
    required String label,
    required String value,
  }) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFEEEEEE)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              // ✅ Icon box (Image 2 — cash icon, green)
              Container(
                height: 32,
                width: 32,
                decoration: BoxDecoration(
                  color: const Color(0xFFEAF3EC),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(
                  icon,
                  size: 18,
                  color: const Color(0xFF4A7C59),
                ),
              ),
              const Spacer(),
              Container(
                padding: const EdgeInsets.symmetric(
                    horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: badgeColor.withOpacity(0.12),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  badgeText,
                  style: TextStyle(
                    fontSize: 9,
                    fontWeight: FontWeight.bold,
                    color: badgeColor,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Text(
            label,
            style: const TextStyle(
              fontSize: 9.5,
              fontWeight: FontWeight.w600,
              color: Color(0xFF9EADBC),
              letterSpacing: 0.8,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Color(0xFF0A1F33),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildVelocityChart() {
    final bars = [0.35, 0.55, 0.4, 0.6, 0.5, 0.85, 0.55, 0.45, 0.6, 0.5, 0.7];

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFEEEEEE)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'REDEMPTION VELOCITY',
            style: TextStyle(
              fontSize: 10.5,
              fontWeight: FontWeight.w600,
              color: Color(0xFF7A8A9A),
              letterSpacing: 1.0,
            ),
          ),
          const SizedBox(height: 20),
          SizedBox(
            height: 80,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: List.generate(bars.length, (i) {
                final isHighlight = i == 5;
                return Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 3),
                    child: Container(
                      height: 80 * bars[i],
                      decoration: BoxDecoration(
                        color: isHighlight
                            ? const Color(0xFF0A1F33)
                            : const Color(0xFFC8D6C4),
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                  ),
                );
              }),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCouponCard({
    required String code,
    required String type,
    required String value,
    required String expires,
    required String status,
    required Color statusColor,
    required String dateLabel,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFEEEEEE)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                code,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF0A1F33),
                  letterSpacing: 0.5,
                ),
              ),
              const Spacer(),
              Container(
                padding: const EdgeInsets.symmetric(
                    horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: statusColor.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  status,
                  style: TextStyle(
                    fontSize: 9.5,
                    fontWeight: FontWeight.bold,
                    color: statusColor,
                    letterSpacing: 0.3,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 5),
          Text(
            type,
            style: const TextStyle(
              fontSize: 12,
              color: Color(0xFF7A8A9A),
            ),
          ),
          const SizedBox(height: 16),
          Container(height: 1, color: const Color(0xFFEEEEEE)),
          const SizedBox(height: 14),
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'VALUE',
                      style: TextStyle(
                        fontSize: 9.5,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF9EADBC),
                        letterSpacing: 0.8,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      value,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF0A1F33),
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      dateLabel,
                      style: const TextStyle(
                        fontSize: 9.5,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF9EADBC),
                        letterSpacing: 0.8,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      expires,
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF4A5A6A),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildBottomNav() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10),
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(top: BorderSide(color: Color(0xFFEEEEEE))),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _navItem(Icons.dashboard, 'Dashboard', true),
          _navItem(Icons.inventory_2_outlined, 'Products', false),
          _navItem(Icons.shopping_bag_outlined, 'Orders', false),
          _navItem(Icons.people_outline, 'Customers', false),
          _navItem(Icons.person_outline, 'Profile', false),
        ],
      ),
    );
  }

  Widget _navItem(IconData icon, String label, bool active) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(
          icon,
          size: 22,
          color: active ? const Color(0xFF0A1F33) : const Color(0xFFB0BEC5),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: TextStyle(
            fontSize: 10,
            fontWeight: active ? FontWeight.bold : FontWeight.normal,
            color: active ? const Color(0xFF0A1F33) : const Color(0xFFB0BEC5),
          ),
        ),
      ],
    );
  }
}