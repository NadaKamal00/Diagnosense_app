// import 'package:flutter/material.dart';
// import 'edit_profile.dart';
// import 'language.dart';
// import 'profile.dart';
// import 'notifications_settings.dart';
// import 'privacy.dart';
// import 'support.dart';

// class SettingsScreen extends StatelessWidget {
//   const SettingsScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xFFF8FAFF),
//       appBar: AppBar(
//         backgroundColor: Colors.transparent,
//         elevation: 0,
//         title: const Text(
//           'Settings',
//           style: TextStyle(color: Color(0xFF0E1A34), fontWeight: FontWeight.bold, fontSize: 20),
//         ),
//         centerTitle: true,
//       ),
//       body: SingleChildScrollView(
//         padding: const EdgeInsets.symmetric(horizontal: 20),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [

//             const SizedBox(height: 10),
//             const Divider(
//               height: 1,
//               thickness: 1.5,
//               color: Color(0xFFD5D5D5),
//               indent: 40,
//               endIndent: 40,
//             ),

//             const SizedBox(height: 20),

//             /// --- 1. Profile Section ---
//             Container(
//               padding: const EdgeInsets.all(16),
//               decoration: BoxDecoration(
//                 color: Colors.white,
//                 borderRadius: BorderRadius.circular(20),
//                 boxShadow: [
//                   BoxShadow(
//                     color: Colors.black.withOpacity(0.03),
//                     blurRadius: 10,
//                     offset: const Offset(0, 5),
//                   ),
//                 ],
//               ),
//               child: Row(
//                 children: [
//                   /// Image (deleted)
//                   // const CircleAvatar(
//                   //   radius: 30,
//                   //   backgroundImage: AssetImage('assets/images/woman.jpg'), // تأكدي من المسار
//                   // ),
//                   const SizedBox(width: 15),
//                   const Expanded(
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Text('Menna Ahmed', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF0E1A34))),
//                         Text('menna@example.com', style: TextStyle(fontSize: 13, color: Color(0xFF8A94A6))),
//                       ],
//                     ),
//                   ),
//                   // Arrow back
//                   IconButton(
//                     onPressed: () {
//                       Navigator.of(context, rootNavigator: true).push(
//                         MaterialPageRoute(builder: (context) => const ProfileScreen()),
//                       );
//                     },
//                     icon: const Icon(Icons.arrow_forward_ios, size: 18, color: Color(0xFF3A80F5)),
//                   ),
//                 ],
//               ),
//             ),

//             const SizedBox(height: 25),

//             /// --- 2. Account Settings Group ---
//             _buildSectionTitle('Account Settings'),
//             _buildSettingsGroup([
//               _buildSettingsItem(
//                 icon: Icons.person_outline,
//                 iconColor: Colors.blue,
//                 title: 'Edit Profile',
//                 onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const EditProfileScreen())),
//               ),
//               _buildSettingsItem(
//                 icon: Icons.language_outlined,
//                 iconColor: Colors.orange,
//                 title: 'Language',
//                 trailingText: 'English',
//                 onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const LanguageScreen())),
//               ),
//               _buildSettingsItem(
//                 icon: Icons.notifications_none_outlined,
//                 iconColor: Colors.purple,
//                 title: 'Notifications',
//                 onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const NotificationSettingsScreen())),
//               ),
//             ]),

//             const SizedBox(height: 20),

//             /// --- 3. Privacy & Support Group ---
//             _buildSectionTitle('More Options'),
//             _buildSettingsGroup([
//               _buildSettingsItem(
//                 icon: Icons.lock_outline,
//                 iconColor: Colors.green,
//                 title: 'Privacy Policy',
//                 onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const PrivacyScreen())),
//               ),
//               _buildSettingsItem(
//                 icon: Icons.help_outline,
//                 iconColor: Colors.teal,
//                 title: 'Support & FAQ',
//                 onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const SupportScreen())),
//               ),
//             ]),

//             const SizedBox(height: 35),

//             /// --- 4. Logout Button ---
//             InkWell(
//               onTap: () {
//                 // TODO : سيتم إضافة كود تسجيل الخروج هنا
//               },
//               borderRadius: BorderRadius.circular(15),
//               child: Container(
//                 width: double.infinity,
//                 padding: const EdgeInsets.symmetric(vertical: 15),
//                 decoration: BoxDecoration(
//                   color: const Color(0xFFFFEBEB),
//                   borderRadius: BorderRadius.circular(42),
//                 ),
//                 child: const Row(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: [
//                     Icon(Icons.logout, color: Colors.red, size: 20),
//                     SizedBox(width: 10),
//                     Text(
//                       'Logout',
//                       style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold, fontSize: 16),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//             const SizedBox(height: 30),
//           ],
//         ),
//       ),
//     );
//   }

//   /// عنوان القسم (مثل Account Settings)
//   Widget _buildSectionTitle(String title) {
//     return Padding(
//       padding: const EdgeInsets.only(left: 5, bottom: 10),
//       child: Text(
//         title,
//         style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: Color(0xFF8A94A6)),
//       ),
//     );
//   }

//   /// حاوية لتجميع العناصر (مثل الكارت)
//   Widget _buildSettingsGroup(List<Widget> items) {
//     return Container(
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(20),
//         border: Border.all(color: const Color(0xFFE5E7EB), width: 1),
//       ),
//       child: Column(children: items),
//     );
//   }

//   /// عنصر واحد في القائمة
//   Widget _buildSettingsItem({
//     required IconData icon,
//     required Color iconColor,
//     required String title,
//     String? trailingText,
//     required VoidCallback onTap,
//   }) {
//     return ListTile(
//       leading: Container(
//         padding: const EdgeInsets.all(8),
//         decoration: BoxDecoration(
//           color: iconColor.withOpacity(0.1),
//           borderRadius: BorderRadius.circular(10),
//         ),
//         child: Icon(icon, color: iconColor, size: 22),
//       ),
//       title: Text(
//         title,
//         style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w500, color: Color(0xFF0E1A34)),
//       ),
//       trailing: Row(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           if (trailingText != null)
//             Text(trailingText, style: const TextStyle(color: Color(0xFF8A94A6), fontSize: 13)),
//           const SizedBox(width: 5),
//           const Icon(Icons.arrow_forward_ios, size: 14, color: Color(0xFFD1D5DB)),
//         ],
//       ),
//       onTap: onTap,
//     );
//   }
// }
