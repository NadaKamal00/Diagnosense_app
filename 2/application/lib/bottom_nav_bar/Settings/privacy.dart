import 'package:flutter/material.dart';

class PrivacyScreen extends StatelessWidget {
  const PrivacyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // 1. حساب الـ Scale Factor الموحد (500 للتابلت / 375 للموبايل)
    final double screenWidth = MediaQuery.of(context).size.width;
    final bool isTablet = screenWidth >= 600;
    final double scaleFactor = isTablet ? (screenWidth / 500) : (screenWidth / 375);

    return Scaffold(
      backgroundColor: const Color(0xFFF8FAff),
      // AppBar متجاوب ومنسق للتابلت والموبايل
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
          'Privacy & Policy',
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
        physics: const BouncingScrollPhysics(),
        child: Padding(
          // الحفاظ على المسافات الأصلية (25 horizontal, 20 vertical)
          padding: EdgeInsets.symmetric(
            horizontal: 25 * scaleFactor,
            vertical: 20 * scaleFactor,
          ),
          child: Column(
            children: [
              /// الخط الفاصل العلوي المتجاوب
              Divider(
                height: 1 * scaleFactor,
                thickness: 1 * scaleFactor,
                color: const Color(0xFFD5D5D5),
              ),

              SizedBox(height: 30 * scaleFactor),

              /// الحاوية الرئيسية للبيانات (Data Box) المتجاوبة
              Container(
                width: double.infinity,
                padding: EdgeInsets.all(24 * scaleFactor), // مساحة داخلية متجاوبة
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(24 * scaleFactor),
                  border: Border.all(
                    color: const Color(0xFFEAEAEA),
                    width: 2 * scaleFactor, // سمك الإطار متجاوب
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    /// قسم Data Policy
                    Text(
                      'Data Policy',
                      style: TextStyle(
                        fontSize: 18 * scaleFactor,
                        fontWeight: FontWeight.w600,
                        color: const Color(0xFF0E1A34),
                      ),
                    ),
                    SizedBox(height: 8 * scaleFactor),
                    Text(
                      'Your data is encrypted and stored securely. We do not share your personal medical records with third parties without your explicit consent.',
                      style: TextStyle(
                        fontSize: 13 * scaleFactor,
                        color: const Color(0xFF0E1A34),
                        fontWeight: FontWeight.w400,
                        height: 1.5, // لراحة العين
                      ),
                    ),

                    SizedBox(height: 35 * scaleFactor),

                    /// قسم Access Log
                    Text(
                      'Access Log',
                      style: TextStyle(
                        fontSize: 15 * scaleFactor,
                        fontWeight: FontWeight.w600,
                        color: const Color(0xFF0E1A34),
                      ),
                    ),
                    SizedBox(height: 10 * scaleFactor),
                    Text(
                      'Last access: Today, 10:00 AM, near Cairo, Egypt.',
                      style: TextStyle(
                        fontSize: 13 * scaleFactor,
                        color: const Color(0xFF0E1A34),
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}