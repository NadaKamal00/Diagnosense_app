import 'package:flutter/material.dart';

class SupportScreen extends StatelessWidget {
  const SupportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // 1. حساب الـ Scale Factor الموحد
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
          'ٍSupport',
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
          // --- المسافات الأصلية ثابتة بالظبط (25 horizontal, 20 vertical) ---
          padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 20),
          child: Column(
            children: [
              /// الخط الفاصل العلوي
              const Divider(height: 1, thickness: 1, color: Color(0xFFD5D5D5)),

              const SizedBox(height: 30), // مسافة ثابتة أصلية

              /// حاوية الدعم الرئيسية (Support Card)
              Container(
                width: double.infinity,
                // --- المسافات الداخلية الأصلية ثابتة (40 vertical, 20 horizontal) ---
                padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(22 * scaleFactor), // متجاوب للشكل
                  border: Border.all(
                    color: const Color(0xFFEAEAEA),
                    width: 2 * scaleFactor,
                  ),
                ),
                child: Column(
                  children: [
                    Text(
                      'Need Help?',
                      style: TextStyle(
                        fontSize: 18 * scaleFactor,
                        fontWeight: FontWeight.w600,
                        color: const Color(0xFF0E1A34),
                      ),
                    ),
                    const SizedBox(height: 10), // مسافة ثابتة
                    Text(
                      'Our support team is available 24/7',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 16 * scaleFactor,
                        color: const Color(0xFF0E1A34),
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    const SizedBox(height: 40), // مسافة ثابتة

                    /// Call Support Button
                    OutlinedButton(
                      onPressed: () {},
                      style: OutlinedButton.styleFrom(
                        // الارتفاع يتناسب مع الحجم الكلي
                        fixedSize: Size(double.maxFinite, 55 * scaleFactor),
                        side: BorderSide(
                          color: const Color(0xFF2563EB),
                          width: 2 * scaleFactor,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(34 * scaleFactor),
                        ),
                      ),
                      child: Text(
                        'Call Support',
                        style: TextStyle(
                          color: const Color(0xFF2563EB),
                          fontSize: 15 * scaleFactor,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),

                    const SizedBox(height: 16), // مسافة ثابتة

                    /// Send Email Button
                    ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF2563EB),
                        fixedSize: Size(double.maxFinite, 55 * scaleFactor),
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(34 * scaleFactor),
                        ),
                      ),
                      child: Text(
                        'Send Email',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 15 * scaleFactor,
                          fontWeight: FontWeight.w600,
                        ),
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