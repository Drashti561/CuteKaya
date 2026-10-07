// import 'package:flutter/material.dart';
// import 'package:google_fonts/google_fonts.dart';

// import 'widgets.dart';
// import 'screens/auth_profile.dart';
// import 'screens/dashboard.dart';
// import 'screens/catalog.dart';
// import 'screens/admin.dart';

// void main() {
//   runApp(const CuteKayaApp());
// }

// class CuteKayaApp extends StatelessWidget {
//   const CuteKayaApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'CuteKaya',
//       debugShowCheckedModeBanner: false,
//       theme: ThemeData(
//         useMaterial3: true,
//         scaffoldBackgroundColor: cream,
//         colorScheme: ColorScheme.fromSeed(
//           seedColor: green,
//         ),
//         textTheme: GoogleFonts.interTextTheme(),
//       ),
//       home: const LoginPage(),
//     );
//   }
// }

// class Shell extends StatefulWidget {
//   const Shell({super.key});

//   @override
//   State<Shell> createState() => _ShellState();
// }

// class _ShellState extends State<Shell> {
//   int tab = 0;

//   final List<Widget> pages = const [
//     DashboardPage(),
//     ProductsPage(),
//     OrdersPage(),
//     CustomersPage(),
//     ProfilePage(),
//   ];

//   void open(
//     Widget page,
//     String title,
//   ) {
//     Navigator.push(
//       context,
//       MaterialPageRoute(
//         builder: (_) {
//           return Scaffold(
//             appBar: CkAppBar(
//               back: true,
//               title: title,
//             ),
//             body: page,
//           );
//         },
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: const CkAppBar(),
//       drawer: Drawer(
//         backgroundColor: cream,
//         child: ListView(
//           children: [
//             DrawerHeader(
//               child: Center(
//                 child: Text(
//                   'CuteKaya',
//                   style: serif(30),
//                 ),
//               ),
//             ),
//             ListTile(
//               title: Text(
//                 'Reviews',
//                 style: body(15),
//               ),
//               trailing: const Icon(
//                 Icons.chevron_right,
//               ),
//               onTap: () {
//                 Navigator.pop(context);
//                 open(
//                   const ReviewsPage(),
//                   'Reviews',
//                 );
//               },
//             ),
//             ListTile(
//               title: Text(
//                 'Marketing & Coupons',
//                 style: body(15),
//               ),
//               trailing: const Icon(
//                 Icons.chevron_right,
//               ),
//               onTap: () {
//                 Navigator.pop(context);
//                 open(
//                   const CouponsPage(),
//                   'Marketing & Coupons',
//                 );
//               },
//             ),
//             ListTile(
//               title: Text(
//                 'Notifications',
//                 style: body(15),
//               ),
//               trailing: const Icon(
//                 Icons.chevron_right,
//               ),
//               onTap: () {
//                 Navigator.pop(context);
//                 open(
//                   const NotificationPage(),
//                   'Notifications',
//                 );
//               },
//             ),
//             ListTile(
//               title: Text(
//                 'About Us Settings',
//                 style: body(15),
//               ),
//               trailing: const Icon(
//                 Icons.chevron_right,
//               ),
//               onTap: () {
//                 Navigator.pop(context);
//                 open(
//                   const AboutPage(),
//                   'About Us Settings',
//                 );
//               },
//             ),
//             ListTile(
//               title: Text(
//                 'Contact Us',
//                 style: body(15),
//               ),
//               trailing: const Icon(
//                 Icons.chevron_right,
//               ),
//               onTap: () {
//                 Navigator.pop(context);
//                 open(
//                   const ContactPage(),
//                   'Contact Us',
//                 );
//               },
//             ),
//             ListTile(
//               title: Text(
//                 'Password Security',
//                 style: body(15),
//               ),
//               trailing: const Icon(
//                 Icons.chevron_right,
//               ),
//               onTap: () {
//                 Navigator.pop(context);
//                 open(
//                   const PasswordPage(),
//                   'Password Security',
//                 );
//               },
//             ),
//           ],
//         ),
//       ),
//       body: IndexedStack(
//         index: tab,
//         children: pages,
//       ),
//       bottomNavigationBar: NavigationBar(
//         backgroundColor: cream,
//         selectedIndex: tab,
//         indicatorColor: mint,
//         onDestinationSelected: (int index) {
//           setState(() {
//             tab = index;
//           });
//         },
//         destinations: [
//           NavigationDestination(
//             icon: const Icon(Icons.grid_view),
//             label: 'Dashboard',
//           ),
//           NavigationDestination(
//             icon: const Icon(
//               Icons.inventory_2_outlined,
//             ),
//             label: 'Products',
//           ),
//           NavigationDestination(
//             icon: const Icon(
//               Icons.local_shipping_outlined,
//             ),
//             label: 'Orders',
//           ),
//           NavigationDestination(
//             icon: const Icon(
//               Icons.groups_outlined,
//             ),
//             label: 'Customers',
//           ),
//           NavigationDestination(
//             icon: const Icon(
//               Icons.person_outline,
//             ),
//             label: 'Profile',
//           ),
//         ],
//       ),
//     );
//   }
// }

// class CkAppBar extends StatelessWidget implements PreferredSizeWidget {
//   final bool back;
//   final String? title;

//   const CkAppBar({
//     super.key,
//     this.back = false,
//     this.title,
//   });

//   @override
//   Size get preferredSize {
//     return const Size.fromHeight(60);
//   }

//   @override
//   Widget build(BuildContext context) {
//     return AppBar(
//       backgroundColor: cream,
//       surfaceTintColor: Colors.transparent,
//       centerTitle: true,
//       leading: back ? const BackButton() : null,
//       title: Text(
//         title ?? 'CuteKaya',
//         style: serif(
//           back ? 18 : 24,
//           w: FontWeight.w500,
//         ),
//       ),
//       actions: const [
//         Icon(Icons.notifications_none),
//         SizedBox(width: 12),
//         Icon(Icons.search),
//         SizedBox(width: 16),
//       ],
//     );
//   }
// }














import 'package:flutter/material.dart';

// ─────────────────────────────────────────
// LOGIN PAGE
// ─────────────────────────────────────────
import 'screens/login_page.dart';

// ─────────────────────────────────────────
// DASHBOARD PAGE
// ─────────────────────────────────────────
// import 'screens/dashboard.dart';

// ─────────────────────────────────────────
// CATALOG PAGE
// ─────────────────────────────────────────
// import 'screens/catalog.dart';

// ─────────────────────────────────────────
// NOTIFICATION PAGE
// ─────────────────────────────────────────
// import 'screens/notification.dart';

// ─────────────────────────────────────────
// ADD PRODUCT PAGE
// ─────────────────────────────────────────
// import 'screens/add_product.dart';

// ─────────────────────────────────────────
// MANAGE CUSTOMER PAGE
// ─────────────────────────────────────────
// import 'screens/manage_customer.dart';

// ─────────────────────────────────────────
// MANAGE ORDERS PAGE
// ─────────────────────────────────────────
// import 'screens/manage_orders.dart';

// ─────────────────────────────────────────
// MARKETING & COUPONS PAGE
// ─────────────────────────────────────────
// import 'screens/marketing_coupons.dart';

// ─────────────────────────────────────────
// CUSTOMER REVIEWS PAGE
// ─────────────────────────────────────────
// import 'screens/customer_reviews.dart';

// ─────────────────────────────────────────
// PASSWORD SECURITY PAGE
// ─────────────────────────────────────────
// import 'screens/password_security.dart';

// ─────────────────────────────────────────
// ABOUT US SETTINGS PAGE
// ─────────────────────────────────────────
// import 'screens/about_us_settings.dart';

// ─────────────────────────────────────────
// CONTACT US MANAGEMENT PAGE
// ─────────────────────────────────────────
// import 'screens/contact_us_management.dart';

// ─────────────────────────────────────────
// PROFILE PAGE
// ─────────────────────────────────────────
  // import 'screens/profile.dart';



  // import 'screens/Practices.dart'; // ✅ Login import


void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'CuteKaya',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: Colors.white,
      ),



// home : const ProductList(), // ✅ Login page active
      // ✅ LOGIN PAGE ACTIVE
      home: const LoginPage(),

      // ─────────────────────────────────────────
      // DASHBOARD PAGE
      // ─────────────────────────────────────────
      // home: const DashboardPage(),

      // ─────────────────────────────────────────
      // CATALOG PAGE
      // ─────────────────────────────────────────
      // home: const CatalogPage(),

      // ─────────────────────────────────────────
      // NOTIFICATION PAGE
      // ─────────────────────────────────────────
      //  home: const NotificationPage(),

      // ─────────────────────────────────────────
      // ADD PRODUCT PAGE
      // ─────────────────────────────────────────
      // home: const AddProductPage(),

      // ─────────────────────────────────────────
      // MANAGE CUSTOMER PAGE
      // ─────────────────────────────────────────
      // home: const ManageCustomerPage(),

      // ─────────────────────────────────────────
      // MANAGE ORDERS PAGE
      // ─────────────────────────────────────────
      // home: const ManageOrdersPage(),

      // ─────────────────────────────────────────
      // MARKETING & COUPONS PAGE
      // ─────────────────────────────────────────
      // home: const MarketingCouponsPage(),

      // ─────────────────────────────────────────
      // CUSTOMER REVIEWS PAGE
      // ─────────────────────────────────────────
      // home: const CustomerReviewsPage(),

      // ─────────────────────────────────────────
      // PASSWORD SECURITY PAGE
      // ─────────────────────────────────────────
      // home: const PasswordSecurityPage(),

      // ─────────────────────────────────────────
      // ABOUT US SETTINGS PAGE
      // ─────────────────────────────────────────
      // home: const AboutUsSettingsPage(),

      // ─────────────────────────────────────────
      // CONTACT US MANAGEMENT PAGE
      // ─────────────────────────────────────────
      // home: const ContactUsManagementPage(),

      // ─────────────────────────────────────────
      // PROFILE PAGE
      // ─────────────────────────────────────────
      // home: const ProfilePage(),
    );
  }
}