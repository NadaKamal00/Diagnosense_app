import 'package:flutter/material.dart';

class NotificationSettingsScreen extends StatefulWidget {
  const NotificationSettingsScreen({super.key});

  @override
  State<NotificationSettingsScreen> createState() => _NotificationSettingsScreenState();
}

class _NotificationSettingsScreenState extends State<NotificationSettingsScreen> {
  bool pushEnabled = true;
  bool emailEnabled = true;
  bool smsEnabled = false;

  @override
  Widget build(BuildContext context) {
    // 1. حساب الـ Scale Factor الموحد (500 للتابلت / 375 للموبايل)
    final double screenWidth = MediaQuery.of(context).size.width;
    final bool isTablet = screenWidth >= 600;
    final double scaleFactor = isTablet ? (screenWidth / 500) : (screenWidth / 375);

    return Scaffold(
      backgroundColor: const Color(0xFFF8FAff),
      // استخدام PreferredSize لحل مشكلة "اللزق" في التابلت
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
          'Notifications',
          style: TextStyle(
            color: const Color(0xFF0E1A34),
            fontWeight: FontWeight.w600,
            fontSize: 18 * scaleFactor,
          ),
        ),
        centerTitle: true,
        automaticallyImplyLeading: false,
      ),
      body: Column(
        children: [
          SizedBox(height: 10 * scaleFactor),
          Divider(
            height: 1 * scaleFactor,
            thickness: 1.5 * scaleFactor,
            color: const Color(0xFFD5D5D5),
            indent: 40 * scaleFactor,
            endIndent: 40 * scaleFactor,
          ),

          Expanded(
            child: ListView(
              physics: const BouncingScrollPhysics(),
              // الحفاظ على المسافات الأصلية (20 horizontal, 25 vertical)
              padding: EdgeInsets.symmetric(
                  horizontal: 20 * scaleFactor,
                  vertical: 25 * scaleFactor
              ),
              children: [
                _buildSettingCard(
                  scale: scaleFactor,
                  title: "Push Notifications",
                  value: pushEnabled,
                  onChanged: (val) => setState(() => pushEnabled = val!),
                ),
                _buildSettingCard(
                  scale: scaleFactor,
                  title: "Email Alerts",
                  value: emailEnabled,
                  onChanged: (val) => setState(() => emailEnabled = val!),
                ),
                _buildSettingCard(
                  scale: scaleFactor,
                  title: "SMS Updates",
                  value: smsEnabled,
                  onChanged: (val) => setState(() => smsEnabled = val!),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSettingCard({
    required double scale,
    required String title,
    required bool value,
    required ValueChanged<bool?> onChanged,
  }) {
    return Container(
      margin: EdgeInsets.only(bottom: 16 * scale), // المسافة الأصلية
      padding: EdgeInsets.symmetric(horizontal: 16 * scale, vertical: 8 * scale), // المسافة الأصلية
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(34 * scale),
        border: Border.all(color: const Color(0xFFCDCDCD), width: .5 * scale),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 10 * scale,
            offset: Offset(0, 4 * scale),
          ),
        ],
      ),
      child: Theme(
        data: ThemeData(
          checkboxTheme: CheckboxThemeData(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5 * scale)),
          ),
        ),
        child: CheckboxListTile(
          title: Text(
            title,
            style: TextStyle(
              fontSize: 15 * scale,
              fontWeight: FontWeight.w500,
              color: const Color(0xFF0E1A34),
            ),
          ),
          value: value,
          onChanged: onChanged,
          activeColor: const Color(0xFF3B82F6),
          checkColor: Colors.white,
          contentPadding: EdgeInsets.zero,
          controlAffinity: ListTileControlAffinity.trailing,
        ),
      ),
    );
  }
}