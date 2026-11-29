import 'package:flutter/material.dart';
import 'package:cutekaya/home.dart';
import 'package:cutekaya/wishlist.dart';
import 'package:cutekaya/shop.dart';
import 'package:cutekaya/Screens/notifications_screen.dart';
import 'package:cutekaya/Screens/search_screen.dart';
import 'package:cutekaya/Screens/cart_screen.dart';
import 'package:cutekaya/profile.dart';
import 'package:cutekaya/Screens/rewards_screen.dart';
import 'package:cutekaya/about_us.dart'; // <-- ADD

class CustomScaffold extends StatefulWidget {
  final Widget body;
  final int currentIndex;
  final bool showBack;

  const CustomScaffold({
    super.key,
    required this.body,
    this.currentIndex = 0,
    this.showBack = false,
  });

  @override
  State<CustomScaffold> createState() => _CustomScaffoldState();
}

class _CustomScaffoldState extends State<CustomScaffold> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  late int _selectedIndex;

  @override
  void initState() {
    super.initState();
    _selectedIndex = widget.currentIndex;
  }

  void _onBottomNavTapped(int index) {
    if (_selectedIndex == index) return;

    setState(() {
      _selectedIndex = index;
    });

    switch (index) {
      case 0:
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const HomeScreen()),
        );
        break;
      case 1:
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const ShopScreen()),
        );
        break;
      case 2:
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const WishlistScreen()),
        );
        break;
      case 3:
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) =>
                const CustomScaffold(currentIndex: 3, body: RewardsScreen()),
          ),
        );
        break;
      case 4:
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) =>
                const CustomScaffold(currentIndex: 4, body: ProfileScreen()),
          ),
        );
        break;
    }
  }

  void _openCart() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) =>
            const CustomScaffold(currentIndex: 5, body: CartScreen()),
      ),
    );
  }

  void _openSearch() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const SearchScreen()),
    );
  }

  void _openNotifications() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) =>
            const CustomScaffold(currentIndex: 4, body: NotificationsScreen()),
      ),
    );
  }

  void _openRewards() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) =>
            const CustomScaffold(currentIndex: 3, body: RewardsScreen()),
      ),
    );
  }

  // ✅ About Us open
  void _openAboutUs() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) =>
            const CustomScaffold(currentIndex: -1, body: AboutUsScreen()),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      backgroundColor: Colors.white,

      // =========================================================
      // DRAWER
      // =========================================================
      drawer: Drawer(
        backgroundColor: Colors.white,
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              decoration: const BoxDecoration(
                color: Colors.white,
                border: Border(
                  bottom: BorderSide(color: Color(0xFFF0F0F2), width: 1.0),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(
                    'assets/images/logo.png',
                    height: 40,
                    fit: BoxFit.contain,
                    errorBuilder: (context, error, stackTrace) => const Text(
                      'Cute Kaya',
                      style: TextStyle(
                        color: Color(0xFF131D31),
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Pure. Natural. Transformative.',
                    style: TextStyle(color: Color(0xFF6B7280), fontSize: 11),
                  ),
                ],
              ),
            ),
            ListTile(
              leading: const Icon(Icons.home_outlined),
              title: const Text('Home'),
              onTap: () {
                Navigator.pop(context);
                if (_selectedIndex != 0) _onBottomNavTapped(0);
              },
            ),
            ListTile(
              leading: const Icon(Icons.search),
              title: const Text('Shop'),
              onTap: () {
                Navigator.pop(context);
                if (_selectedIndex != 1) _onBottomNavTapped(1);
              },
            ),
            ListTile(
              leading: const Icon(Icons.favorite_outline),
              title: const Text('Wishlist'),
              onTap: () {
                Navigator.pop(context);
                if (_selectedIndex != 2) _onBottomNavTapped(2);
              },
            ),
            ListTile(
              leading: const Icon(Icons.shopping_bag_outlined),
              title: const Text('My Cart'),
              onTap: () {
                Navigator.pop(context);
                _openCart();
              },
            ),
            ListTile(
              leading: const Icon(Icons.local_offer_outlined),
              title: Row(
                children: [
                  const Text('Offers & Rewards'),
                  const SizedBox(width: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 6,
                      vertical: 2,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFFB8860B),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: const Text(
                      'NEW',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 9,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 0.5,
                      ),
                    ),
                  ),
                ],
              ),
              onTap: () {
                Navigator.pop(context);
                _openRewards();
              },
            ),

            // ✅ ABOUT US — nava item
            ListTile(
              leading: const Icon(Icons.info_outline),
              title: const Text('About Us'),
              onTap: () {
                Navigator.pop(context);
                _openAboutUs();
              },
            ),
          ],
        ),
      ),

      // =========================================================
      // APP BAR
      // =========================================================
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        scrolledUnderElevation: 0,
        surfaceTintColor: Colors.transparent,
        automaticallyImplyLeading: false,
        titleSpacing: 0,
        title: Row(
          children: [
            IconButton(
              icon: Icon(
                widget.showBack ? Icons.arrow_back : Icons.menu,
                color: const Color(0xFF1B233D),
                size: 22,
              ),
              onPressed: () {
                if (widget.showBack) {
                  Navigator.pop(context);
                } else {
                  _scaffoldKey.currentState?.openDrawer();
                }
              },
              padding: const EdgeInsets.symmetric(horizontal: 6),
              constraints: const BoxConstraints(minWidth: 34, minHeight: 34),
            ),
            Image.asset(
              'assets/images/logo.png',
              height: 30,
              width: 30,
              fit: BoxFit.contain,
              errorBuilder: (context, error, stackTrace) =>
                  const Icon(Icons.spa, color: Color(0xFF1B233D), size: 24),
            ),
            const Expanded(
              child: Center(
                child: Text(
                  'CuteKaya',
                  style: TextStyle(
                    color: Color(0xFF1B233D),
                    fontWeight: FontWeight.w300,
                    fontSize: 20,
                    fontFamily: 'Serif',
                    letterSpacing: 0.3,
                  ),
                ),
              ),
            ),
            IconButton(
              icon: const Icon(
                Icons.search,
                color: Color(0xFF1B233D),
                size: 22,
              ),
              onPressed: _openSearch,
              padding: EdgeInsets.zero,
              constraints: const BoxConstraints(minWidth: 32, minHeight: 32),
              visualDensity: VisualDensity.compact,
            ),
            const SizedBox(width: 2),
            IconButton(
              icon: const Icon(
                Icons.notifications_none_outlined,
                color: Color(0xFF1B233D),
                size: 22,
              ),
              onPressed: _openNotifications,
              padding: EdgeInsets.zero,
              constraints: const BoxConstraints(minWidth: 32, minHeight: 32),
              visualDensity: VisualDensity.compact,
            ),
            const SizedBox(width: 2),
            IconButton(
              icon: const Icon(
                Icons.shopping_bag_outlined,
                color: Color(0xFF1B233D),
                size: 22,
              ),
              onPressed: _openCart,
              padding: EdgeInsets.zero,
              constraints: const BoxConstraints(minWidth: 32, minHeight: 32),
              visualDensity: VisualDensity.compact,
            ),
            const SizedBox(width: 6),
          ],
        ),
      ),

      // =========================================================
      // BODY
      // =========================================================
      body: widget.body,

      // =========================================================
      // BOTTOM NAVIGATION BAR
      // =========================================================
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          border: Border(top: BorderSide(color: Color(0xFFF0F0F2), width: 1.0)),
        ),
        child: BottomNavigationBar(
          currentIndex: _selectedIndex < 0 ? 0 : _selectedIndex.clamp(0, 4),
          onTap: _onBottomNavTapped,
          type: BottomNavigationBarType.fixed,
          backgroundColor: Colors.white,
          elevation: 0,
          selectedItemColor: _selectedIndex < 0
              ? const Color(0xFF9E9DAA)
              : const Color(0xFF192038),
          unselectedItemColor: const Color(0xFF9E9DAA),
          selectedFontSize: 9.0,
          unselectedFontSize: 9.0,
          items: const [
            BottomNavigationBarItem(
              icon: Padding(
                padding: EdgeInsets.only(bottom: 3),
                child: Icon(Icons.home_outlined, size: 20),
              ),
              activeIcon: Padding(
                padding: EdgeInsets.only(bottom: 3),
                child: Icon(Icons.home, size: 20),
              ),
              label: 'HOME',
            ),
            BottomNavigationBarItem(
              icon: Padding(
                padding: EdgeInsets.only(bottom: 3),
                child: Icon(Icons.search, size: 20),
              ),
              activeIcon: Padding(
                padding: EdgeInsets.only(bottom: 3),
                child: Icon(Icons.search, size: 20),
              ),
              label: 'SHOP',
            ),
            BottomNavigationBarItem(
              icon: Padding(
                padding: EdgeInsets.only(bottom: 3),
                child: Icon(Icons.favorite_outline, size: 20),
              ),
              activeIcon: Padding(
                padding: EdgeInsets.only(bottom: 3),
                child: Icon(Icons.favorite, size: 20),
              ),
              label: 'WISHLIST',
            ),
            BottomNavigationBarItem(
              icon: Padding(
                padding: EdgeInsets.only(bottom: 3),
                child: Icon(Icons.local_offer_outlined, size: 20),
              ),
              activeIcon: Padding(
                padding: EdgeInsets.only(bottom: 3),
                child: Icon(Icons.local_offer, size: 20),
              ),
              label: 'OFFERS',
            ),
            BottomNavigationBarItem(
              icon: Padding(
                padding: EdgeInsets.only(bottom: 3),
                child: Icon(Icons.person_outline, size: 20),
              ),
              activeIcon: Padding(
                padding: EdgeInsets.only(bottom: 3),
                child: Icon(Icons.person, size: 20),
              ),
              label: 'ACCOUNT',
            ),
          ],
        ),
      ),
    );
  }
}
