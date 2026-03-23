import 'package:application/bottom_nav_bar/Home/radiology/radiology_details.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class RadiologyScreen extends StatelessWidget {
  const RadiologyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // تطبيق المعادلة المعتمدة للـ Responsive
    final double screenWidth = MediaQuery.of(context).size.width;
    final bool isTablet = screenWidth >= 600;
    final double scaleFactor = isTablet ? (screenWidth / 500) : (screenWidth / 375);

    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FE),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        toolbarHeight: 56 * scaleFactor,
        leadingWidth: (isTablet ? 90 : 70) * scaleFactor, // تضبيط العرض للتابلت
        leading: Container(
          margin: EdgeInsets.only(left: (isTablet ? 20 : 12) * scaleFactor),
          alignment: Alignment.centerLeft,
          child: ClipOval(
            child: Material(
              color: Colors.transparent,
              child: InkWell(
                onTap: () => Navigator.pop(context),
                child: Padding(
                  padding: EdgeInsets.all(8 * scaleFactor),
                  child: Icon(
                    Icons.arrow_back_ios,
                    color: const Color(0xFF0E1A34),
                    size: 20 * scaleFactor,
                  ),
                ),
              ),
            ),
          ),
        ),
        title: Text(
          'Radiology',
          style: TextStyle(
            color: const Color(0xFF0E1A34),
            fontWeight: FontWeight.bold,
            fontSize: 18 * scaleFactor,
          ),
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          SizedBox(height: 10 * scaleFactor),
          Divider(
            height: 1,
            thickness: 1.5,
            color: const Color(0xFFD5D5D5),
            indent: 40 * scaleFactor,
            endIndent: 40 * scaleFactor,
          ),
          Expanded(
            child: ListView( // استخدام ListView أفضل من SingleChildScrollView للـ Lists
              padding: EdgeInsets.symmetric(
                horizontal: (isTablet ? 24 : 20) * scaleFactor,
                vertical: 20 * scaleFactor,
              ),
              children: [
                _buildRadiologyCard(
                  context,
                  scaleFactor,
                  type: 'X-Ray',
                  title: 'Chest X-Ray Report.pdf',
                  date: 'Oct 05, 2023',
                  ref: 'Dr.wilson . City Imaging Center',
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) => const RadiologyDetailsScreen(),
                      ),
                    );
                  },
                ),
                SizedBox(height: 16 * scaleFactor),
                _buildRadiologyCard(
                  context,
                  scaleFactor,
                  type: 'MRI',
                  title: 'MRI Knee Report.pdf',
                  date: 'Apr 12, 2019',
                  ref: 'Dr.wilson . Ortho Specialty Clinic',
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) => const RadiologyDetailsScreen(),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRadiologyCard(
      BuildContext context,
      double scaleFactor, {
        required String type,
        required String title,
        required String date,
        required String ref,
        required VoidCallback onTap,
      }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(16 * scaleFactor),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14 * scaleFactor),
          border: Border.all(
            color: const Color(0xFFCDCDCD),
            width: .5 * scaleFactor,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.04),
              blurRadius: 10 * scaleFactor,
              offset: Offset(0, 4 * scaleFactor),
            ),
          ],
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // أيقونة الملف الجانبية
            Container(
              width: 44 * scaleFactor,
              height: 40 * scaleFactor,
              padding: EdgeInsets.all(10 * scaleFactor),
              decoration: BoxDecoration(
                color: const Color(0xFFEDF2FF),
                borderRadius: BorderRadius.circular(8 * scaleFactor),
              ),
              child: SvgPicture.asset(
                'assets/Icons/file-icon.svg',
                width: 16 * scaleFactor,
                height: 20 * scaleFactor,
                colorFilter: const ColorFilter.mode(
                  Color(0xFF777777),
                  BlendMode.srcIn,
                ),
              ),
            ),

            SizedBox(width: 14 * scaleFactor),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // السطر الأول: النوع والتاريخ
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 10 * scaleFactor,
                          vertical: 4 * scaleFactor,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFFEFF4FF),
                          borderRadius: BorderRadius.circular(6 * scaleFactor),
                        ),
                        child: Text(
                          type,
                          style: TextStyle(
                            color: const Color(0xFF2563EB),
                            fontSize: 12 * scaleFactor,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      Text(
                        date,
                        style: TextStyle(
                          color: const Color(0xFF939393),
                          fontSize: 11 * scaleFactor,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: 8 * scaleFactor),

                  // السطر الثاني: العنوان وكلمة Open
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Flexible(
                        child: Text(
                          title,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 13 * scaleFactor,
                            fontWeight: FontWeight.w600,
                            color: const Color(0xFF0E1A34),
                          ),
                        ),
                      ),
                      Text(
                        'Open',
                        style: TextStyle(
                          color: const Color(0xFF2563EB),
                          fontWeight: FontWeight.w600,
                          fontSize: 12 * scaleFactor,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 4 * scaleFactor),
                  // السطر الثالث: المرجع
                  Text(
                    'Ref: $ref',
                    style: TextStyle(
                      color: const Color(0xFF939393),
                      fontSize: 11 * scaleFactor,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}