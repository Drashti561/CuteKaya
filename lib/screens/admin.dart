
// import 'package:flutter/material.dart';
// import '../widgets.dart';

// class CouponsPage extends StatelessWidget {
//   const CouponsPage({super.key});

//   Widget coupon(
//     String code,
//     String type,
//     String vLabel,
//     String value,
//     String dLabel,
//     String date,
//     String status,
//   ) {
//     return Opacity(
//       opacity: status == 'Scheduled' ? 0.6 : 1.0,
//       child: Box(
//         child: Column(
//           children: [
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       code,
//                       style: serif(22),
//                     ),
//                     Text(
//                       type,
//                       style: body(
//                         15,
//                         Colors.black54,
//                       ),
//                     ),
//                   ],
//                 ),
//                 Pill(
//                   status,
//                   bg: status == 'Active'
//                       ? mint
//                       : greyBg,
//                   fg: status == 'Active'
//                       ? green
//                       : Colors.black54,
//                 ),
//               ],
//             ),
//             const Divider(height: 24),
//             Row(
//               mainAxisAlignment:
//                   MainAxisAlignment.spaceBetween,
//               children: [
//                 Column(
//                   crossAxisAlignment:
//                       CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       vLabel,
//                       style: label(),
//                     ),
//                     Text(
//                       value,
//                       style: body(
//                         14,
//                         navy,
//                         FontWeight.w700,
//                       ),
//                     ),
//                   ],
//                 ),
//                 Column(
//                   crossAxisAlignment:
//                       CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       dLabel,
//                       style: label(),
//                     ),
//                     Text(
//                       date,
//                       style: body(
//                         14,
//                         navy,
//                         FontWeight.w700,
//                       ),
//                     ),
//                   ],
//                 ),
//               ],
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return PageBody(
//       title: 'Marketing & Coupons',
//       subtitle:
//           'Manage rewards and campaign performance.',
//       children: [
//         const Row(
//           children: [
//             Expanded(
//               child: Box(
//                 child: Text(
//                   'TOTAL REDEEMED\n1,284',
//                 ),
//               ),
//             ),
//             SizedBox(width: 12),
//             Expanded(
//               child: Box(
//                 child: Text(
//                   'REVENUE\n42.1k',
//                 ),
//               ),
//             ),
//           ],
//         ),

//         Box(
//           child: Column(
//             crossAxisAlignment:
//                 CrossAxisAlignment.start,
//             children: [
//               Text(
//                 'REDEMPTION VELOCITY',
//                 style: label(),
//               ),
//               const SizedBox(height: 14),
//               SizedBox(
//                 height: 90,
//                 child: Row(
//                   crossAxisAlignment:
//                       CrossAxisAlignment.end,
//                   mainAxisAlignment:
//                       MainAxisAlignment.spaceAround,
//                   children: [
//                     for (final double h in [
//                       30.0,
//                       45.0,
//                       60.0,
//                       50.0,
//                       90.0,
//                       70.0,
//                       40.0,
//                       65.0,
//                     ])
//                       Container(
//                         width: 8,
//                         height: h,
//                         decoration: BoxDecoration(
//                           color: h == 90.0
//                               ? green
//                               : green.withValues(
//                                   alpha: 0.35,
//                                 ),
//                           borderRadius:
//                               BorderRadius.circular(4),
//                         ),
//                       ),
//                   ],
//                 ),
//               ),
//             ],
//           ),
//         ),

//         const SectionRow(
//           'Active Coupons',
//           'View History',
//         ),

//         coupon(
//           'SUMMER24',
//           'Percentage Discount',
//           'VALUE',
//           '25% OFF',
//           'EXPIRES',
//           '31 Aug 2024',
//           'Active',
//         ),

//         coupon(
//           'WELCOME50',
//           'Fixed Amount',
//           'VALUE',
//           '50% OFF',
//           'EXPIRES',
//           '15 Dec 2024',
//           'Active',
//         ),

//         coupon(
//           'FLASH10',
//           'Fixed Amount',
//           'VALUE',
//           '10% OFF',
//           'STARTS',
//           '01 Jun 2024',
//           'Scheduled',
//         ),
//       ],
//     );
//   }
// }

// class AboutPage extends StatelessWidget {
//   const AboutPage({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return PageBody(
//       title: 'About Us Settings',
//       subtitle:
//           'Refine the brand narrative and visual identity for the public storefront.',
//       children: [
//         const Box(
//           child: Field(
//             'Our Story',
//             hint:
//                 'Tell the world how Botanica began...',
//             lines: 5,
//           ),
//         ),
//         const Box(
//           child: Field(
//             'Our Mission',
//             hint: 'Define your purpose...',
//             lines: 3,
//           ),
//         ),
//         const Box(
//           child: Field(
//             'Our Vision',
//             hint: 'Where are you heading?',
//             lines: 3,
//           ),
//         ),
//         const Box(
//           color: Color(0xFFEFF5EA),
//           border: Colors.transparent,
//           child: Text(
//             'Updates to these sections will trigger a cache refresh on the main site. Changes typically take 1-2 minutes to propagate globally.',
//           ),
//         ),
//         const Btn(
//           'Save Changes',
//           icon: Icons.save_alt,
//         ),
//       ],
//     );
//   }
// }

// class ContactPage extends StatefulWidget {
//   const ContactPage({super.key});

//   @override
//   State<ContactPage> createState() =>
//       _ContactPageState();
// }

// class _ContactPageState extends State<ContactPage> {
//   bool chat = true;

//   @override
//   Widget build(BuildContext context) {
//     return PageBody(
//       title: 'Contact Us Management',
//       subtitle:
//           'Configure how customers reach out to your botanical boutique.',
//       children: [
//         const Box(
//           child: Column(
//             children: [
//               Field(
//                 'Support Email',
//                 initial:
//                     'supportcutekayas@gmail.com',
//                 icon: Icons.alternate_email,
//               ),
//               Field(
//                 'Contact Number',
//                 initial: '+91 1234567809',
//                 icon: Icons.phone_outlined,
//               ),
//             ],
//           ),
//         ),

//         Box(
//           color: const Color(0xFFEFF5EA),
//           child: Column(
//             crossAxisAlignment:
//                 CrossAxisAlignment.start,
//             children: [
//               Text(
//                 'Real-time Assistance',
//                 style: body(
//                   15,
//                   navy,
//                   FontWeight.w700,
//                 ),
//               ),
//               const Text(
//                 'Enable customers to chat with experts during store hours.',
//               ),
//               SwitchListTile(
//                 contentPadding: EdgeInsets.zero,

//                 // FIXED:
//                 // activeColor -> activeThumbColor
//                 activeThumbColor: green,

//                 title: Text(
//                   'Live Chat Visibility',
//                   style: body(
//                     14,
//                     navy,
//                     FontWeight.w700,
//                   ),
//                 ),
//                 value: chat,
//                 onChanged: (v) {
//                   setState(() {
//                     chat = v;
//                   });
//                 },
//               ),
//             ],
//           ),
//         ),

//         const Box(
//           child: Column(
//             children: [
//               Field(
//                 'Street & Studio',
//                 initial: 'Ahmedabad',
//                 lines: 3,
//               ),
//               Field(
//                 'City & Postal Code',
//                 initial:
//                     'San Francisco, CA 94107',
//               ),
//             ],
//           ),
//         ),

//         const Btn(
//           'Save Changes',
//           icon: Icons.save_outlined,
//         ),
//       ],
//     );
//   }
// }

// class NotificationPage extends StatelessWidget {
//   const NotificationPage({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return PageBody(
//       title: 'Notification',
//       subtitle:
//           'Send a push notification to your customers.',
//       children: [
//         const Field(
//           'Notification Title',
//           hint:
//               'e.g. New Seasonal Collection!',
//         ),

//         const Field(
//           'Message Body',
//           hint:
//               'Craft a compelling message for your audience...',
//           lines: 4,
//         ),

//         Text(
//           'NOTIFICATION IMAGE (OPTIONAL)',
//           style: label(),
//         ),

//         const SizedBox(height: 6),

//         Container(
//           height: 160,
//           width: double.infinity,
//           margin:
//               const EdgeInsets.only(bottom: 18),
//           decoration: BoxDecoration(
//             color: greyBg,
//             borderRadius:
//                 BorderRadius.circular(8),
//             border: Border.all(
//               color: Colors.black26,
//             ),
//           ),
//           child: Column(
//             mainAxisAlignment:
//                 MainAxisAlignment.center,
//             children: [
//               const Icon(
//                 Icons.add_photo_alternate_outlined,
//               ),
//               const SizedBox(height: 8),
//               Text(
//                 'Tap to upload asset',
//                 style: body(14),
//               ),
//               Text(
//                 'JPG, PNG, WEBP · Max 2MB',
//                 style: body(
//                   11,
//                   Colors.black45,
//                 ),
//               ),
//             ],
//           ),
//         ),

//         Text(
//           'TARGET AUDIENCE',
//           style: label(),
//         ),

//         const SizedBox(height: 8),

//         const Chips([
//           'All Users',
//           'New Users',
//           'Premium Members',
//           'Inactive (30d+)',
//         ]),

//         const SizedBox(height: 18),

//         Text(
//           'DELIVERY SCHEDULE',
//           style: label(),
//         ),

//         const SizedBox(height: 8),

//         const Chips([
//           'Send Now',
//           'Schedule Date',
//         ]),

//         const SizedBox(height: 20),

//         const Btn(
//           'Send Notification',
//           icon: Icons.send_outlined,
//         ),
//       ],
//     );
//   }
// }

// class PasswordPage extends StatefulWidget {
//   const PasswordPage({super.key});

//   @override
//   State<PasswordPage> createState() =>
//       _PasswordPageState();
// }

// class _PasswordPageState
//     extends State<PasswordPage> {
//   final pw = TextEditingController();

//   int get strength {
//     final p = pw.text;
//     var s = 0;

//     if (p.length >= 12) {
//       s++;
//     }

//     if (RegExp(r'[A-Z]').hasMatch(p) &&
//         RegExp(r'[a-z]').hasMatch(p)) {
//       s++;
//     }

//     if (RegExp(r'\d').hasMatch(p)) {
//       s++;
//     }

//     if (RegExp(r'[^A-Za-z0-9]').hasMatch(p)) {
//       s++;
//     }

//     return s;
//   }

//   @override
//   void dispose() {
//     pw.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return PageBody(
//       title: 'Password Security',
//       subtitle:
//           'Maintain the integrity of your administrative account with regular password updates and robust security standards.',
//       children: [
//         Box(
//           child: Column(
//             crossAxisAlignment:
//                 CrossAxisAlignment.start,
//             children: [
//               const Field(
//                 'Current Password',
//                 obscure: true,
//                 icon: Icons.visibility_outlined,
//               ),

//               Text(
//                 'NEW PASSWORD',
//                 style: label(),
//               ),

//               const SizedBox(height: 6),

//               TextField(
//                 controller: pw,
//                 obscureText: true,
//                 onChanged: (_) {
//                   setState(() {});
//                 },
//                 decoration: InputDecoration(
//                   hintText:
//                       'Min. 12 characters',
//                   filled: true,
//                   fillColor: Colors.white,
//                   suffixIcon: const Icon(
//                     Icons.visibility_outlined,
//                   ),
//                   border: OutlineInputBorder(
//                     borderRadius:
//                         BorderRadius.circular(8),
//                   ),
//                 ),
//               ),

//               const SizedBox(height: 8),

//               Row(
//                 children: [
//                   for (var i = 0; i < 4; i++)
//                     Expanded(
//                       child: Container(
//                         height: 4,
//                         margin:
//                             const EdgeInsets.only(
//                           right: 6,
//                         ),
//                         color: i < strength
//                             ? green
//                             : Colors.black12,
//                       ),
//                     ),
//                 ],
//               ),

//               const SizedBox(height: 14),

//               const Field(
//                 'Confirm New Password',
//                 obscure: true,
//                 icon: Icons.visibility_outlined,
//               ),

//               const Btn(
//                 'Update Password',
//                 icon:
//                     Icons.verified_user_outlined,
//               ),
//             ],
//           ),
//         ),
//       ],
//     );
//   }
// }
