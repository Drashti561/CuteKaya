// import 'package:flutter/material.dart';
// import '../widgets.dart';
// import '../main.dart';

// class LoginPage extends StatelessWidget {
//   const LoginPage({super.key});
//   @override
//   Widget build(BuildContext context) => Scaffold(
//         body: Center(
//           child: ConstrainedBox(
//             constraints: const BoxConstraints(maxWidth: 400),
//             child: ListView(padding: const EdgeInsets.all(28), shrinkWrap: true, children: [
//               const SizedBox(height: 40),
//               Center(child: Text('Cute Kaya', style: serif(40))),
//               const SizedBox(height: 40),
//               const Field('Email', hint: 'you@example.com'),
//               const Field('Password', hint: '••••••••', obscure: true),
//               Btn('Login', onTap: () => Navigator.pushReplacement(
//                   context, MaterialPageRoute(builder: (_) => const Shell()))),
//               Center(child: Text('Forgot Password?', style: body(14))),
//               const SizedBox(height: 40),
//               Center(child: Text("Don't have an account? Sign Up", style: body(14))),
//               const SizedBox(height: 30),
//               Center(child: Text('VEGAN & CRUELTY FREE  •  ETHICALLY SOURCED  •  PARABEN FREE',
//                   textAlign: TextAlign.center, style: label(Colors.black26))),
//             ]),
//           ),
//         ),
//       );
// }

// class ProfilePage extends StatelessWidget {
//   const ProfilePage({super.key});
//   @override
//   Widget build(BuildContext context) => PageBody(title: '', children: [
//         const Center(child: CircleAvatar(radius: 52, backgroundColor: green, child: Icon(Icons.person, size: 56, color: Colors.white))),
//         const SizedBox(height: 12),
//         Center(child: Text('Sojitra Krishna', style: serif(24))),
//         Center(child: Text('SENIOR OPERATIONS LEAD', style: label())),
//         const SizedBox(height: 24),
//         Text('PERSONAL SPACE', style: label(green)),
//         const SizedBox(height: 10),
//         const Box(child: Column(children: [
//           Field('Display Name', initial: 'Sojitra Krishna', icon: Icons.person),
//           Field('Work Email', initial: 'ksojitra56@gmail.com', icon: Icons.email),
//           Field('Employee ID', initial: 'Krishna - 12', icon: Icons.badge),
//           Field('Department', initial: 'B.tech (IT)', icon: Icons.credit_card),
//           Field('Administrative Role', initial: 'Senior Operations Lead', icon: Icons.shield_outlined),
//         ])),
//         const Btn('Reset Password', icon: Icons.lock),
//         Btn('Logout Session', icon: Icons.logout, outline: true, color: danger,
//             onTap: () => Navigator.pushReplacement(
//                 context, MaterialPageRoute(builder: (_) => const LoginPage()))),
//       ]);
// }
