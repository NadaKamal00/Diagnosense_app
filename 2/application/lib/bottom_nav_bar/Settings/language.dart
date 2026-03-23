import 'package:flutter/material.dart';

class LanguageScreen extends StatefulWidget {
  const LanguageScreen({super.key});

  @override
  State<LanguageScreen> createState() => _LanguageScreenState();
}

class _LanguageScreenState extends State<LanguageScreen> {
  String selectedLanguage = 'English';

  @override
  Widget build(BuildContext context) {
    // 1. حساب الـ Scale Factor الموحد (500 للتابلت / 375 للموبايل)
    final double screenWidth = MediaQuery.of(context).size.width;
    final bool isTablet = screenWidth >= 600;
    final double scaleFactor = isTablet ? (screenWidth / 500) : (screenWidth / 375);

    return Scaffold(
      backgroundColor: const Color(0xFFF8FAff),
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
          'Language',
          style: TextStyle(
            color: const Color(0xFF0E1A34),
            fontWeight: FontWeight.w600,
            fontSize: 18 * scaleFactor,
          ),
        ),
        centerTitle: true,
        automaticallyImplyLeading: false,
      ),
      body: Padding(
        // الحفاظ على المسافات الأصلية (25، 20) مع جعلها متجاوبة
        padding: EdgeInsets.symmetric(
          horizontal: 25 * scaleFactor,
          vertical: 20 * scaleFactor,
        ),
        child: Column(
          children: [
            /// الخط الفاصل العلوي (نفس خصائص الكود الأصلي)
            Divider(
              height: 1 * scaleFactor,
              thickness: 1 * scaleFactor,
              color: const Color(0xFFD5D5D5),
            ),

            SizedBox(height: 30 * scaleFactor),

            /// --- اختيار لغة English ---
            _buildLanguageOption(
              scale: scaleFactor,
              title: "English",
              isSelected: selectedLanguage == 'English',
              onTap: () {
                setState(() {
                  selectedLanguage = 'English';
                });
              },
            ),

            SizedBox(height: 20 * scaleFactor),

            /// --- اختيار لغة Arabic ---
            _buildLanguageOption(
              scale: scaleFactor,
              title: "Arabic (العربية)",
              isSelected: selectedLanguage == 'Arabic',
              onTap: () {
                setState(() {
                  selectedLanguage = 'Arabic';
                });
              },
            ),
          ],
        ),
      ),
    );
  }

  /// ويدجت خيار اللغة بنفس مقاسات الـ Padding والـ Radius الأصلية
  Widget _buildLanguageOption({
    required double scale,
    required String title,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12 * scale), // نفس الرقم الأصلي
      child: Container(
        width: double.infinity,
        // المسافات الداخلية الأصلية (20، 18)
        padding: EdgeInsets.symmetric(horizontal: 20 * scale, vertical: 18 * scale),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(15 * scale), // نفس الرقم الأصلي
          border: Border.all(
            color: isSelected ? const Color(0xFF3B82F6) : const Color(0xFFE2E8F0),
            width: (isSelected ? 2 : 1.5) * scale,
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              title,
              style: TextStyle(
                fontSize: 16 * scale, // نفس الرقم الأصلي
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                color: const Color(0xFF0E1A34),
              ),
            ),
            if (isSelected)
              CircleAvatar(
                radius: 5 * scale, // نفس الرقم الأصلي
                backgroundColor: const Color(0xFF3B82F6),
              ),
          ],
        ),
      ),
    );
  }
}