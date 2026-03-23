import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'edit_profile.dart';
// import 'edit_profile.dart'; // تأكدي من المسار الصحيح عندك

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  // الحسابات الموحدة للـ Responsive
  double getScaleFactor(BuildContext context) {
    final double screenWidth = MediaQuery.of(context).size.width;
    final bool isTablet = screenWidth >= 600;
    return isTablet ? (screenWidth / 500) : (screenWidth / 375);
  }

  void _showLongPressOptions(String value, double scale) {
    showModalBottomSheet(
      context: context,
      shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(20 * scale))),
      builder: (context) => SafeArea(
        child: Wrap(
          children: [
            ListTile(
              leading: Icon(Icons.copy, color: const Color(0xFF3B82F6), size: 22 * scale),
              title: Text('Copy to clipboard', style: TextStyle(fontSize: 15 * scale)),
              onTap: () {
                Clipboard.setData(ClipboardData(text: value));
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Copied!")));
              },
            ),
            ListTile(
              leading: Icon(Icons.edit, color: const Color(0xFF3B82F6), size: 22 * scale),
              title: Text('Edit this info', style: TextStyle(fontSize: 15 * scale)),
              onTap: () {
                Navigator.pop(context);
                _navigateToEdit();
              },
            ),
          ],
        ),
      ),
    );
  }

  void _navigateToEdit() {
    Navigator.push(context, MaterialPageRoute(builder: (context) => const EditProfileScreen()));
  }

  @override
  Widget build(BuildContext context) {
    final double scaleFactor = getScaleFactor(context);
    final bool isTablet = MediaQuery.of(context).size.width >= 600;

    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFF),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        toolbarHeight: 56 * scaleFactor,
        leadingWidth: (isTablet ? 100 : 70) * scaleFactor,
        leading: Container(
          margin: EdgeInsets.only(left: (isTablet ? 20 : 12) * scaleFactor),
          alignment: Alignment.centerLeft,
          child: IconButton(
            icon: Icon(
              Icons.arrow_back_ios,
              color: const Color(0xFF0E1A34),
              size: 20 * scaleFactor,
            ),
            onPressed: () => Navigator.pop(context),
          ),
        ),
        title: Text(
          'My Profile',
          style: TextStyle(
            color: const Color(0xFF0E1A34),
            fontWeight: FontWeight.w600,
            fontSize: 18 * scaleFactor,
          ),
        ),
        centerTitle: true,
        automaticallyImplyLeading: false,
      ),
      body: SingleChildScrollView(
        // الحفاظ على المسافة الأصلية 20 ثابتة
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          children: [
            const SizedBox(height: 30), // مسافة ثابتة

            /// --- الحاوية الرئيسية للمعلومات ---
            Container(
              padding: const EdgeInsets.all(20), // مسافة داخلية ثابتة للأصلي
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24 * scaleFactor),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF2563EB).withOpacity(0.05),
                    blurRadius: 20 * scaleFactor,
                    offset: Offset(0, 10 * scaleFactor),
                  ),
                ],
              ),
              child: Column(
                children: [
                  _buildProfileItem(
                    scale: scaleFactor,
                    icon: Icons.person_outline_rounded,
                    label: "Full Name",
                    value: "Menna Elsayd",
                  ),
                  _buildDivider(),
                  _buildProfileItem(
                    scale: scaleFactor,
                    icon: Icons.email_outlined,
                    label: "Email Address",
                    value: "Menna@Menna.com",
                  ),
                  _buildDivider(),
                  _buildProfileItem(
                    scale: scaleFactor,
                    icon: Icons.phone_android_outlined,
                    label: "Phone Number",
                    value: "+1234 567 890",
                  ),
                ],
              ),
            ),

            const SizedBox(height: 50), // مسافة ثابتة أصلية

            /// --- زر التعديل ---
            _buildEditNavigationButton(scaleFactor),

            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileItem({
    required double scale,
    required IconData icon,
    required String label,
    required String value,
  }) {
    return GestureDetector(
      onLongPress: () => _showLongPressOptions(value, scale),
      behavior: HitTestBehavior.opaque,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 12), // ثابتة
        child: Row(
          children: [
            Container(
              padding: EdgeInsets.all(10 * scale),
              decoration: BoxDecoration(
                color: const Color(0xFFEFF6FF),
                borderRadius: BorderRadius.circular(12 * scale),
              ),
              child: Icon(icon, color: const Color(0xFF3B82F6), size: 22 * scale),
            ),
            const SizedBox(width: 15),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(label,
                      style: TextStyle(
                          fontSize: 12 * scale,
                          color: const Color(0xFF8A94A6),
                          fontWeight: FontWeight.w500)),
                  const SizedBox(height: 4),
                  Text(value,
                      style: TextStyle(
                          fontSize: 15 * scale,
                          color: const Color(0xFF0E1A34),
                          fontWeight: FontWeight.w600)),
                ],
              ),
            ),
            Icon(Icons.arrow_forward_ios, size: 14 * scale, color: const Color(0xFFD1D5DB)),
          ],
        ),
      ),
    );
  }

  Widget _buildDivider() {
    return Divider(height: 1, thickness: 0.5, color: Colors.grey.withOpacity(0.2));
  }

  Widget _buildEditNavigationButton(double scale) => GestureDetector(
    onTap: _navigateToEdit,
    child: Container(
      width: double.infinity,
      height: 55 * scale,
      decoration: BoxDecoration(
        gradient: const LinearGradient(colors: [Color(0xFF2563EB), Color(0xFF3B82F6)]),
        borderRadius: BorderRadius.circular(16 * scale),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF3B82F6).withOpacity(0.3),
            blurRadius: 12 * scale,
            offset: Offset(0, 6 * scale),
          )
        ],
      ),
      child: Center(
        child: Text('Edit Profile Information',
            style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 16 * scale)),
      ),
    ),
  );
}