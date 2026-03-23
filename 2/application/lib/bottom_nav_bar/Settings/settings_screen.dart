import 'package:flutter/material.dart';
import 'edit_profile.dart';
import 'language.dart';
import 'profile.dart';
import 'notifications_settings.dart';
import 'privacy.dart';
import 'support.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final double screenWidth = MediaQuery.of(context).size.width;
    final bool isTablet = screenWidth >= 600;

    // السر هنا: في التابلت هنثبت الـ scaleFactor عند 1.3 عشان العناصر تكون واضحة وكبيرة
    // وفي الموبايل هيفضل معتمد على الحسبة بتاعتك (375)
    final double scaleFactor = isTablet ? 1.3 : (screenWidth / 375);

    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFF),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        toolbarHeight: 56 * scaleFactor,
        title: Text(
          'Settings',
          style: TextStyle(
            color: const Color(0xFF0E1A34),
            fontWeight: FontWeight.bold,
            fontSize: 20 * scaleFactor,
          ),
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Center(
          child: Container(
            // في التابلت بنخليه ياخد 85% من عرض الشاشة عشان ميبقاش "مضغوط"
            width: isTablet ? screenWidth * 0.85 : screenWidth,
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              padding: EdgeInsets.symmetric(horizontal: 20 * (isTablet ? 1 : scaleFactor)),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 10 * scaleFactor),
                  Center(
                    child: Divider(
                      height: 1,
                      thickness: 1.5 * scaleFactor,
                      color: const Color(0xFFD5D5D5),
                      // تحجيم الـ Divider في التابلت
                      indent: isTablet ? 150 : 40 * scaleFactor,
                      endIndent: isTablet ? 150 : 40 * scaleFactor,
                    ),
                  ),

                  SizedBox(height: 25 * scaleFactor),

                  /// --- 1. Profile Section ---
                  _buildProfileSection(context, scaleFactor),

                  SizedBox(height: 25 * scaleFactor),

                  /// --- 2. Account Settings Group ---
                  _buildSectionTitle('Account Settings', scaleFactor),
                  _buildSettingsGroup([
                    _buildSettingsItem(
                      icon: Icons.person_outline,
                      iconColor: Colors.blue,
                      title: 'Edit Profile',
                      scale: scaleFactor,
                      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const EditProfileScreen())),
                    ),
                    _buildSettingsItem(
                      icon: Icons.language_outlined,
                      iconColor: Colors.orange,
                      title: 'Language',
                      trailingText: 'English',
                      scale: scaleFactor,
                      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const LanguageScreen())),
                    ),
                    _buildSettingsItem(
                      icon: Icons.notifications_none_outlined,
                      iconColor: Colors.purple,
                      title: 'Notifications',
                      scale: scaleFactor,
                      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const NotificationSettingsScreen())),
                    ),
                  ], scaleFactor),

                  SizedBox(height: 20 * scaleFactor),

                  /// --- 3. More Options Group ---
                  _buildSectionTitle('More Options', scaleFactor),
                  _buildSettingsGroup([
                    _buildSettingsItem(
                      icon: Icons.lock_outline,
                      iconColor: Colors.green,
                      title: 'Privacy Policy',
                      scale: scaleFactor,
                      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const PrivacyScreen())),
                    ),
                    _buildSettingsItem(
                      icon: Icons.help_outline,
                      iconColor: Colors.teal,
                      title: 'Support & FAQ',
                      scale: scaleFactor,
                      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const SupportScreen())),
                    ),
                  ], scaleFactor),

                  SizedBox(height: 40 * scaleFactor),

                  /// --- 4. Logout Button ---
                  _buildLogoutButton(scaleFactor),

                  SizedBox(height: 30 * scaleFactor),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildProfileSection(BuildContext context, double scale) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16 * scale, vertical: 20 * scale),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20 * scale),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 10 * scale, offset: Offset(0, 5 * scale)),
        ],
      ),
      child: Row(
        children: [
          SizedBox(width: 10 * scale),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Menna Ahmed',
                    style: TextStyle(fontSize: 18 * scale, fontWeight: FontWeight.bold, color: const Color(0xFF0E1A34))),
                Text('menna@example.com',
                    style: TextStyle(fontSize: 13 * scale, color: const Color(0xFF8A94A6))),
              ],
            ),
          ),
          IconButton(
            onPressed: () {
              Navigator.of(context, rootNavigator: true).push(MaterialPageRoute(builder: (context) => const ProfileScreen()));
            },
            icon: Icon(Icons.arrow_forward_ios, size: 18 * scale, color: const Color(0xFF3A80F5)),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title, double scale) {
    return Padding(
      padding: EdgeInsets.only(left: 5 * scale, bottom: 10 * scale),
      child: Text(title,
          style: TextStyle(fontSize: 15 * scale, fontWeight: FontWeight.w600, color: const Color(0xFF8A94A6))),
    );
  }

  Widget _buildSettingsGroup(List<Widget> items, double scale) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20 * scale),
        border: Border.all(color: const Color(0xFFE5E7EB), width: 1 * scale),
      ),
      child: Column(children: items),
    );
  }

  Widget _buildSettingsItem({
    required IconData icon,
    required Color iconColor,
    required String title,
    String? trailingText,
    required double scale,
    required VoidCallback onTap,
  }) {
    return ListTile(
      onTap: onTap,
      contentPadding: EdgeInsets.symmetric(horizontal: 16 * scale, vertical: 4 * scale),
      leading: Container(
        padding: EdgeInsets.all(8 * scale),
        decoration: BoxDecoration(
          color: iconColor.withOpacity(0.1),
          borderRadius: BorderRadius.circular(10 * scale),
        ),
        child: Icon(icon, color: iconColor, size: 22 * scale),
      ),
      title: Text(title,
          style: TextStyle(fontSize: 15 * scale, fontWeight: FontWeight.w500, color: const Color(0xFF0E1A34))),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (trailingText != null)
            Text(trailingText, style: TextStyle(color: const Color(0xFF8A94A6), fontSize: 13 * scale)),
          SizedBox(width: 5 * scale),
          Icon(Icons.arrow_forward_ios, size: 14 * scale, color: const Color(0xFFD1D5DB)),
        ],
      ),
    );
  }

  Widget _buildLogoutButton(double scale) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(vertical: 16 * scale),
      decoration: BoxDecoration(
        color: const Color(0xFFFFEBEB),
        borderRadius: BorderRadius.circular(42 * scale),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.logout, color: Colors.red, size: 20 * scale),
          SizedBox(width: 10 * scale),
          Text('Logout',
              style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold, fontSize: 16 * scale)),
        ],
      ),
    );
  }
}