import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import 'dashboard.dart';
import 'catalog.dart';
import 'notification.dart';
import 'manage_orders.dart';
import 'manage_customer.dart';
import 'profile.dart';
import 'marketing_coupons.dart';

class CustomerReviewsPage extends StatefulWidget {
  const CustomerReviewsPage({super.key});

  @override
  State<CustomerReviewsPage> createState() => _CustomerReviewsPageState();
}

class _CustomerReviewsPageState extends State<CustomerReviewsPage> {
  static const String baseUrl = 'http://10.223.145.201/cashfree_api/';

  static const Color navy = Color(0xFF0A1F33);
  static const Color green = Color(0xFF4A7C59);
  static const Color muted = Color(0xFF9EADBC);
  static const Color red = Color(0xFFE53935);
  static const Color background = Color(0xFFF7F8FA);

  String _selectedFilter = 'ALL';
  bool _showSearchBar = false;
  bool _isLoading = true;

  final TextEditingController _searchCtrl = TextEditingController();

  List<Map<String, dynamic>> _reviews = [];

  @override
  void initState() {
    super.initState();
    _loadReviews();
  }

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  bool _isFlagged(dynamic value) {
    return value == true ||
        value == 1 ||
        value.toString() == '1' ||
        value.toString().toLowerCase() == 'true';
  }

  int _ratingOf(Map<String, dynamic> review) {
    return int.tryParse((review['rating'] ?? 0).toString()) ?? 0;
  }

  int get _totalReviews => _reviews.length;

  int get _totalRating =>
      _reviews.fold<int>(0, (sum, review) => sum + _ratingOf(review));

  double get _averageRating =>
      _totalReviews == 0 ? 0 : _totalRating / _totalReviews;

  int get _positiveReviews =>
      _reviews.where((review) => _ratingOf(review) >= 4).length;

  int get _criticalReviews => _reviews.where((review) {
    final rating = _ratingOf(review);
    return rating > 0 && rating <= 2;
  }).length;

  int get _positivePercentage => _totalReviews == 0
      ? 0
      : ((_positiveReviews / _totalReviews) * 100).round();

  int get _criticalPercentage => _totalReviews == 0
      ? 0
      : ((_criticalReviews / _totalReviews) * 100).round();

  String get _sentimentLabel {
    if (_totalReviews == 0) return 'No Reviews';
    if (_averageRating >= 4.5) return 'Excellent';
    if (_averageRating >= 3.5) return 'Very Good';
    if (_averageRating >= 2.5) return 'Good';
    if (_averageRating >= 1.5) return 'Average';
    return 'Poor';
  }

  Future<void> _loadReviews() async {
    if (!mounted) return;
    setState(() => _isLoading = true);

    try {
      final response = await http.get(Uri.parse('${baseUrl}admin_reviews.php'));

      final result = jsonDecode(response.body);

      if (response.statusCode == 200 && result['success'] == true) {
        final data = result['data'] ?? [];

        if (!mounted) return;

        setState(() {
          _reviews = List<Map<String, dynamic>>.from(data);
        });
      } else {
        throw Exception(result['message'] ?? 'Failed to load reviews');
      }
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Reviews loading error: $e'),
          backgroundColor: red,
        ),
      );
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  List<Map<String, dynamic>> get _filteredReviews {
    List<Map<String, dynamic>> result = List.from(_reviews);

    if (_selectedFilter == 'PENDING') {
      result = result
          .where((r) => (r['review_status'] ?? 'PENDING') == 'PENDING')
          .toList();
    } else if (_selectedFilter == 'FLAGGED') {
      result = result.where((r) => _isFlagged(r['flagged'])).toList();
    }

    final search = _searchCtrl.text.trim().toLowerCase();

    if (search.isNotEmpty) {
      result = result.where((r) {
        return (r['name'] ?? '').toString().toLowerCase().contains(search) ||
            (r['product'] ?? '').toString().toLowerCase().contains(search) ||
            (r['text'] ?? '').toString().toLowerCase().contains(search) ||
            (r['title'] ?? '').toString().toLowerCase().contains(search);
      }).toList();
    }

    return result;
  }

  Future<bool> _sendAction({
    required int reviewId,
    required String action,
    String reply = '',
  }) async {
    try {
      final response = await http.post(
        Uri.parse('${baseUrl}admin_reviews.php'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'review_id': reviewId,
          'action': action,
          'reply': reply,
        }),
      );

      final result = jsonDecode(response.body);

      if (response.statusCode == 200 && result['success'] == true) {
        return true;
      }

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(result['message'] ?? 'Action failed'),
            backgroundColor: red,
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Connection error: $e'), backgroundColor: red),
        );
      }
    }

    return false;
  }

  Future<void> _onAction(String action, String name, int index) async {
    if (index < 0 || index >= _reviews.length) return;

    final reviewId = int.tryParse(_reviews[index]['review_id'].toString());
    if (reviewId == null) return;

    if (action == 'DELETE') {
      final confirmed = await showDialog<bool>(
        context: context,
        builder: (ctx) => AlertDialog(
          title: const Text('Delete Review?'),
          content: Text('Delete review by $name permanently?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: const Text('CANCEL'),
            ),
            TextButton(
              onPressed: () => Navigator.pop(ctx, true),
              child: const Text('DELETE', style: TextStyle(color: red)),
            ),
          ],
        ),
      );

      if (confirmed != true) return;
    }

    final success = await _sendAction(reviewId: reviewId, action: action);
    if (!success || !mounted) return;

    setState(() {
      if (action == 'DELETE') {
        _reviews.removeWhere(
          (r) => r['review_id'].toString() == reviewId.toString(),
        );
      } else if (action == 'APPROVE') {
        _reviews[index]['review_status'] = 'APPROVED';
      } else if (action == 'REJECT') {
        _reviews[index]['review_status'] = 'REJECTED';
      } else if (action == 'MARK SAFE') {
        _reviews[index]['flagged'] = false;
      }
    });

    final messages = {
      'APPROVE': 'Review by $name approved!',
      'REJECT': 'Review by $name rejected',
      'DELETE': 'Review by $name deleted',
      'MARK SAFE': 'Review marked safe — $name',
    };

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(messages[action] ?? 'Action completed'),
        backgroundColor: action == 'REJECT' || action == 'DELETE' ? red : green,
      ),
    );
  }

  void _openReplyDialog(int index) {
    if (index < 0 || index >= _reviews.length) return;

    final review = _reviews[index];
    final replyCtrl = TextEditingController(
      text: review['replyMessage']?.toString() ?? '',
    );

    bool sending = false;

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (dialogContext, dialogSetState) {
            return AlertDialog(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
              title: Text('Reply to ${review['name']}'),
              content: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF5F7FA),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'ORIGINAL REVIEW',
                            style: TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                              color: muted,
                            ),
                          ),
                          const SizedBox(height: 5),
                          Text(
                            review['text']?.toString() ?? '',
                            style: const TextStyle(fontSize: 12, color: navy),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 15),
                    TextField(
                      controller: replyCtrl,
                      maxLines: 4,
                      decoration: InputDecoration(
                        hintText: 'Write your reply here...',
                        filled: true,
                        fillColor: const Color(0xFFF8FAFC),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              actions: [
                TextButton(
                  onPressed: sending
                      ? null
                      : () => Navigator.pop(dialogContext),
                  child: const Text('CANCEL'),
                ),
                ElevatedButton(
                  onPressed: sending
                      ? null
                      : () async {
                          final reply = replyCtrl.text.trim();

                          if (reply.isEmpty) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('Please write a reply'),
                                backgroundColor: red,
                              ),
                            );
                            return;
                          }

                          final id = int.tryParse(
                            review['review_id'].toString(),
                          );
                          if (id == null) return;

                          dialogSetState(() => sending = true);

                          final success = await _sendAction(
                            reviewId: id,
                            action: 'REPLY',
                            reply: reply,
                          );

                          if (!dialogContext.mounted) return;

                          if (success) {
                            setState(() {
                              _reviews[index]['replyMessage'] = reply;
                            });

                            Navigator.pop(dialogContext);

                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  'Reply saved for ${review['name']}',
                                ),
                                backgroundColor: green,
                              ),
                            );
                          } else {
                            dialogSetState(() => sending = false);
                          }
                        },
                  style: ElevatedButton.styleFrom(backgroundColor: navy),
                  child: sending
                      ? const SizedBox(
                          height: 15,
                          width: 15,
                          child: CircularProgressIndicator(
                            color: Colors.white,
                            strokeWidth: 2,
                          ),
                        )
                      : const Text(
                          'REPLY NOW',
                          style: TextStyle(color: Colors.white),
                        ),
                ),
              ],
            );
          },
        );
      },
    ).then((_) => replyCtrl.dispose());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: background,
      drawer: _buildDrawer(),
      body: SafeArea(
        child: Column(
          children: [
            _buildAppBar(),
            if (_showSearchBar) _buildSearchBar(),
            Expanded(
              child: RefreshIndicator(
                onRefresh: _loadReviews,
                child: SingleChildScrollView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  padding: const EdgeInsets.fromLTRB(20, 16, 20, 40),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildSentimentHeader(),
                      const SizedBox(height: 16),
                      _buildSentimentCards(),
                      const SizedBox(height: 20),
                      _buildFilterTabs(),
                      const SizedBox(height: 14),
                      if (_isLoading)
                        const Center(
                          child: Padding(
                            padding: EdgeInsets.all(30),
                            child: CircularProgressIndicator(),
                          ),
                        )
                      else if (_filteredReviews.isEmpty)
                        const Center(
                          child: Padding(
                            padding: EdgeInsets.all(30),
                            child: Text(
                              'No reviews found',
                              style: TextStyle(color: muted),
                            ),
                          ),
                        )
                      else
                        ..._filteredReviews.map((review) {
                          final index = _reviews.indexOf(review);
                          return _buildReviewCard(review, index);
                        }),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: _buildBottomNav(),
    );
  }

  // ================= HEADER =================

  Widget _buildAppBar() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      color: Colors.white,
      child: Row(
        children: [
          Builder(
            builder: (context) => GestureDetector(
              onTap: () => Scaffold.of(context).openDrawer(),
              child: const Icon(Icons.menu, color: navy, size: 24),
            ),
          ),
          const SizedBox(width: 12),
          SizedBox(
            height: 32,
            width: 32,
            child: Image.asset(
              'assets/images/logo.png',
              fit: BoxFit.contain,
              errorBuilder: (_, __, ___) => const Icon(Icons.spa, color: navy),
            ),
          ),
          const SizedBox(width: 10),
          const Text(
            'CuteKaya',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: navy,
            ),
          ),
          const Spacer(),
          IconButton(
            icon: const Icon(Icons.notifications_none, color: navy),
            onPressed: () => _openPage(const NotificationPage()),
          ),
          IconButton(
            icon: Icon(
              _showSearchBar ? Icons.close : Icons.search,
              color: navy,
            ),
            onPressed: () {
              setState(() {
                _showSearchBar = !_showSearchBar;
                if (!_showSearchBar) _searchCtrl.clear();
              });
            },
          ),
        ],
      ),
    );
  }

  Widget _buildSearchBar() {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
      child: TextField(
        controller: _searchCtrl,
        autofocus: true,
        onChanged: (_) => setState(() {}),
        decoration: InputDecoration(
          hintText: 'Search reviews...',
          prefixIcon: const Icon(Icons.search, color: muted),
          filled: true,
          fillColor: const Color(0xFFF5F7FA),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
  }

  void _openPage(Widget page) {
    Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => page));
  }

  // ================= DRAWER =================

  Widget _buildDrawer() {
    return Drawer(
      backgroundColor: Colors.white,
      child: SafeArea(
        child: Column(
          children: [
            Container(
              width: double.infinity,
              color: navy,
              padding: const EdgeInsets.symmetric(vertical: 25),
              child: Column(
                children: [
                  Image.asset(
                    'assets/images/logo.png',
                    height: 65,
                    width: 65,
                    errorBuilder: (_, __, ___) =>
                        const Icon(Icons.spa, size: 50, color: Colors.white),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    'CuteKaya Admin',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 19,
                    ),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    'Management Panel',
                    style: TextStyle(color: Colors.white70, fontSize: 12),
                  ),
                ],
              ),
            ),
            Expanded(
              child: ListView(
                padding: EdgeInsets.zero,
                children: [
                  _drawerItem(
                    Icons.dashboard_outlined,
                    'Dashboard',
                    const DashboardPage(),
                  ),
                  _drawerItem(
                    Icons.inventory_2_outlined,
                    'Products',
                    const CatalogPage(),
                  ),
                  _drawerItem(
                    Icons.shopping_bag_outlined,
                    'Orders',
                    const ManageOrdersPage(),
                  ),
                  _drawerItem(
                    Icons.people_outline,
                    'Customers',
                    const ManageCustomerPage(),
                  ),
                  _drawerItem(
                    Icons.notifications_outlined,
                    'Notifications',
                    const NotificationPage(),
                  ),
                  _drawerItem(
                    Icons.local_offer_outlined,
                    'Coupons',
                    const MarketingCouponsPage(),
                  ),
                  _drawerItem(
                    Icons.reviews_outlined,
                    'Reviews',
                    const CustomerReviewsPage(),
                    selected: true,
                  ),
                  _drawerItem(
                    Icons.person_outline,
                    'Profile',
                    const ProfilePage(),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _drawerItem(
    IconData icon,
    String title,
    Widget page, {
    bool selected = false,
  }) {
    return ListTile(
      leading: Icon(icon, color: selected ? green : navy),
      title: Text(
        title,
        style: TextStyle(
          color: selected ? green : navy,
          fontWeight: selected ? FontWeight.w600 : FontWeight.normal,
        ),
      ),
      selected: selected,
      selectedTileColor: green.withOpacity(0.08),
      onTap: () {
        Navigator.pop(context);
        if (!selected) _openPage(page);
      },
    );
  }

  // ================= SENTIMENT HEADER =================

  Widget _buildSentimentHeader() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFEEEEEE)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'GLOBAL SENTIMENT',
            style: TextStyle(
              fontSize: 9.5,
              fontWeight: FontWeight.w600,
              color: muted,
              letterSpacing: 1,
            ),
          ),
          const SizedBox(height: 6),
          Row(
            children: [
              Expanded(
                child: Text(
                  _sentimentLabel,
                  style: const TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                    color: navy,
                  ),
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.star, color: green, size: 16),
                      const SizedBox(width: 4),
                      Text(
                        _averageRating.toStringAsFixed(1),
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: navy,
                        ),
                      ),
                    ],
                  ),
                  Text(
                    '$_totalReviews Reviews',
                    style: const TextStyle(fontSize: 10, color: muted),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  // ================= SENTIMENT CARDS =================

  Widget _buildSentimentCards() {
    return Row(
      children: [
        Expanded(
          child: _sentimentCard(
            'Positive',
            _positivePercentage,
            _positiveReviews,
            green,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _sentimentCard(
            'Critical',
            _criticalPercentage,
            _criticalReviews,
            red,
          ),
        ),
      ],
    );
  }

  Widget _sentimentCard(String title, int percentage, int count, Color color) {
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
          Text(
            title,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: navy,
            ),
          ),
          const SizedBox(height: 10),
          LinearProgressIndicator(
            value: _totalReviews == 0 ? 0 : count / _totalReviews,
            minHeight: 3,
            backgroundColor: const Color(0xFFE8ECF0),
            valueColor: AlwaysStoppedAnimation<Color>(color),
          ),
          const SizedBox(height: 8),
          Text(
            '$percentage%',
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: navy,
            ),
          ),
          Text(
            '$count reviews',
            style: const TextStyle(fontSize: 10, color: muted),
          ),
        ],
      ),
    );
  }

  // ================= FILTERS =================

  Widget _buildFilterTabs() {
    const filters = ['ALL', 'PENDING', 'FLAGGED'];

    return SizedBox(
      height: 32,
      child: Row(
        children: filters.map((filter) {
          final active = _selectedFilter == filter;

          return GestureDetector(
            onTap: () => setState(() => _selectedFilter = filter),
            child: Container(
              margin: const EdgeInsets.only(right: 22),
              child: Column(
                children: [
                  Text(
                    filter,
                    style: TextStyle(
                      fontSize: 11.5,
                      fontWeight: FontWeight.w600,
                      color: active ? navy : muted,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Container(
                    height: 2,
                    width: 26,
                    color: active ? navy : Colors.transparent,
                  ),
                ],
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  // ================= REVIEW CARD =================

  Widget _buildReviewCard(Map<String, dynamic> review, int index) {
    final flagged = _isFlagged(review['flagged']);
    final hasReply = (review['replyMessage'] ?? '').toString().isNotEmpty;

    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: flagged ? red.withOpacity(0.3) : const Color(0xFFEEEEEE),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (flagged) ...[
            const Row(
              children: [
                Icon(Icons.flag, color: red, size: 14),
                SizedBox(width: 5),
                Text(
                  'POTENTIAL SPAM DETECTED',
                  style: TextStyle(
                    fontSize: 9.5,
                    fontWeight: FontWeight.bold,
                    color: red,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
          ],
          Row(
            children: [
              Container(
                height: 42,
                width: 42,
                decoration: BoxDecoration(
                  color: const Color(0xFFEAF3EC),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Center(
                  child: Text(
                    review['initials']?.toString() ?? '',
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: green,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      review['name']?.toString() ?? '',
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: navy,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      review['time']?.toString() ?? '',
                      style: const TextStyle(fontSize: 11, color: muted),
                    ),
                  ],
                ),
              ),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: List.generate(5, (i) {
                  return Icon(
                    Icons.star,
                    size: 15,
                    color: i < _ratingOf(review)
                        ? green
                        : const Color(0xFFE0E4E8),
                  );
                }),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: const Color(0xFFEAF3EC),
              borderRadius: BorderRadius.circular(6),
            ),
            child: Text(
              review['product']?.toString() ?? '',
              style: const TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.w600,
                color: green,
              ),
            ),
          ),
          if ((review['title'] ?? '').toString().isNotEmpty) ...[
            const SizedBox(height: 8),
            Text(
              review['title'].toString(),
              style: const TextStyle(
                fontSize: 12.5,
                fontWeight: FontWeight.w600,
                color: navy,
              ),
            ),
          ],
          const SizedBox(height: 10),
          Text(
            review['text']?.toString() ?? '',
            style: const TextStyle(
              fontSize: 12.5,
              color: Color(0xFF4A5A6A),
              height: 1.5,
            ),
          ),
          if (review['verified'] == true) ...[
            const SizedBox(height: 6),
            const Row(
              children: [
                Icon(Icons.verified, size: 12, color: green),
                SizedBox(width: 4),
                Text(
                  'VERIFIED PURCHASE',
                  style: TextStyle(
                    fontSize: 9,
                    fontWeight: FontWeight.bold,
                    color: green,
                  ),
                ),
              ],
            ),
          ],
          if (hasReply) ...[
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: const Color(0xFFEAF3EC),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Row(
                    children: [
                      Icon(Icons.reply, color: green, size: 14),
                      SizedBox(width: 6),
                      Text(
                        'ADMIN REPLY',
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                          color: green,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(
                    review['replyMessage']?.toString() ?? '',
                    style: const TextStyle(
                      fontSize: 12,
                      color: navy,
                      height: 1.4,
                    ),
                  ),
                ],
              ),
            ),
          ],
          const SizedBox(height: 14),
          _buildActions(
            review['review_status']?.toString() ?? 'PENDING',
            flagged,
            review['name']?.toString() ?? '',
            index,
          ),
        ],
      ),
    );
  }

  // ================= ACTIONS =================

  Widget _buildActions(String status, bool flagged, String name, int index) {
    if (flagged) {
      return Row(
        children: [
          Expanded(
            child: GestureDetector(
              onTap: () => _onAction('DELETE', name, index),
              child: _outlinedBtnRed('DELETE'),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: GestureDetector(
              onTap: () => _onAction('MARK SAFE', name, index),
              child: _outlinedBtn('MARK SAFE'),
            ),
          ),
        ],
      );
    }

    if (status == 'PENDING') {
      return Row(
        children: [
          Expanded(
            child: GestureDetector(
              onTap: () => _onAction('REJECT', name, index),
              child: _outlinedBtn('REJECT'),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: GestureDetector(
              onTap: () => _onAction('APPROVE', name, index),
              child: _filledBtn('APPROVE'),
            ),
          ),
        ],
      );
    }

    return SizedBox(
      width: double.infinity,
      child: GestureDetector(
        onTap: () => _openReplyDialog(index),
        child: _outlinedBtnWithIcon('REPLY TO CUSTOMER'),
      ),
    );
  }

  Widget _outlinedBtn(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 11),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: const Color(0xFFD8DEE5)),
      ),
      child: Center(
        child: Text(
          text,
          style: const TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.bold,
            color: navy,
          ),
        ),
      ),
    );
  }

  Widget _outlinedBtnRed(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 11),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: red),
      ),
      child: Center(
        child: Text(
          text,
          style: const TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.bold,
            color: red,
          ),
        ),
      ),
    );
  }

  Widget _filledBtn(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 11),
      decoration: BoxDecoration(
        color: navy,
        borderRadius: BorderRadius.circular(6),
      ),
      child: Center(
        child: Text(
          text,
          style: const TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
      ),
    );
  }

  Widget _outlinedBtnWithIcon(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: const Color(0xFFD8DEE5)),
      ),
      child: const Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.reply, color: navy, size: 14),
          SizedBox(width: 6),
          Text(
            'REPLY TO CUSTOMER',
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.bold,
              color: navy,
            ),
          ),
        ],
      ),
    );
  }

  // ================= BOTTOM NAV =================

  Widget _buildBottomNav() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 8),
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(top: BorderSide(color: Color(0xFFEEEEEE))),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _navItem(
            Icons.grid_view_rounded,
            'Dashboard',
            () => _openPage(const DashboardPage()),
          ),
          _navItem(
            Icons.layers_outlined,
            'Products',
            () => _openPage(const CatalogPage()),
          ),
          _navItem(
            Icons.shopping_bag_outlined,
            'Orders',
            () => _openPage(const ManageOrdersPage()),
          ),
          _navItem(
            Icons.people_outline,
            'Customers',
            () => _openPage(const ManageCustomerPage()),
          ),
          _navItem(
            Icons.person_outline,
            'Profile',
            () => _openPage(const ProfilePage()),
          ),
        ],
      ),
    );
  }

  Widget _navItem(IconData icon, String label, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              height: 32,
              width: 32,
              child: Icon(icon, color: muted, size: 22),
            ),
            const SizedBox(height: 4),
            Text(label, style: const TextStyle(fontSize: 11, color: muted)),
          ],
        ),
      ),
    );
  }
}
