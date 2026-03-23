import 'package:flutter/material.dart';

class VisitTimelineScreen extends StatefulWidget {
  const VisitTimelineScreen({super.key});

  @override
  State<VisitTimelineScreen> createState() => _VisitTimelineScreenState();
}

class _VisitTimelineScreenState extends State<VisitTimelineScreen> {
  final List<Map<String, dynamic>> timelineData = [
    {
      'day': '15', 'month': 'NOV', 'year': '2023', 'type': 'VISIT',
      'title': 'Annual Check-up', 'subtitle': 'Dr. Smith',
      'notes': '"Patient presents with mild fatigue. BP 130/85."',
      'dotColor': const Color(0xFF2563EB), 'showYearTag': true,
    },
    {
      'day': '22', 'month': 'OCT', 'year': '2023', 'type': 'REPORT',
      'title': 'Lipid Panel Results', 'subtitle': 'LabCorp',
      'notes': '"LDL is borderline high."',
      'dotColor': const Color(0xFF2563EB), 'showYearTag': false,
    },
    {
      'day': '10', 'month': 'OCT', 'year': '2023', 'type': 'TEST',
      'title': 'Chest X-Ray', 'subtitle': 'City Imaging',
      'notes': '', 'dotColor': const Color(0xFF2563EB), 'showYearTag': false,
    },
    {
      'day': '08', 'month': 'NOV', 'year': '2020', 'type': 'VISIT',
      'title': 'General Consultation', 'subtitle': 'Dr. Ahmed',
      'notes': '"Follow-up on previous symptoms."',
      'dotColor': const Color(0xFF2563EB), 'showYearTag': true,
    },
    {
      'day': '10', 'month': 'OCT', 'year': '2020', 'type': 'REPORT',
      'title': 'Blood Sugar Test', 'subtitle': 'Alpha Lab',
      'notes': '"Results within normal range."',
      'dotColor': const Color(0xFF2563EB), 'showYearTag': false,
    },
  ];

  @override
  Widget build(BuildContext context) {
    // حساب الـ Responsive Factor
    final double screenWidth = MediaQuery.of(context).size.width;
    final double scale = screenWidth / 375;
    final bool isTablet = screenWidth >= 600;

    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FE),

      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        toolbarHeight: 56 * scale,
        leadingWidth: (isTablet ? 100 : 70) * scale, // مساحة كافية للـ Leading
        leading: Container(
          // المحافظة على نفس مكان الأيقونة بالظبط بالـ Margin بتاعك
          margin: EdgeInsets.only(left: (isTablet ? 20 : 12) * scale),
          alignment: Alignment.centerLeft, // لضمان ثبات مكان السهم لليسار
          child: ClipOval( // لضمان إن الدائرة تكون منتظمة
            child: Material(
              color: Colors.transparent, // شفاف عشان ميبوظش الـ AppBar
              child: InkWell(
                // ضبط الـ Splash عشان يكون دائرة في النص
                onTap: () => Navigator.pop(context),
                child: Padding(
                  padding: EdgeInsets.all(8 * scale), // مساحة الدائرة حول السهم
                  child: Icon(
                    Icons.arrow_back_ios,
                    color: const Color(0xFF0E1A34),
                    size: 20 * scale,
                  ),
                ),
              ),
            ),
          ),
        ),
        title: Text(
            'Timeline',
            style: TextStyle(
                color: const Color(0xFF0E1A34),
                fontWeight: FontWeight.bold,
                fontSize: 18 * scale
            )
        ),
        centerTitle: true,
      ),

      body: Column(
        children: [
          SizedBox(height: 10 * scale),

          Divider(
            height: 1,
            thickness: 1.5 * scale,
            color: const Color(0xFFD5D5D5),
            indent: 40 * scale,
            endIndent: 40 * scale,
          ),

          Expanded(
            child: ListView.builder(
              padding: EdgeInsets.symmetric(
                  horizontal: 20 * scale,
                  vertical: (isTablet ? 15 : 20) * scale
              ),
              itemCount: timelineData.length,
              itemBuilder: (context, index) {
                final data = timelineData[index];
                bool showYear = data['showYearTag'] ?? false;

                return Column(
                  children: [
                    if (showYear) _buildYearHeader(data['year'], scale, isTablet),
                    _buildTimelineItem(index, data, scale, isTablet),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  // ويدجت السنة اللي بتظهر في النص
  Widget _buildYearHeader(String year, double scale, bool isTablet) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: (isTablet ? 10 : 15) * scale),
      child: Row(
        children: [
          SizedBox(width: (isTablet ? 55 : 66) * scale),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 12 * scale, vertical: 4 * scale),
            decoration: BoxDecoration(
              color: const Color(0xFFF1F5F9),
              borderRadius: BorderRadius.circular(6 * scale),
              border: Border.all(color: const Color(0xFFD8D8D8) ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.04),
                  blurRadius: 10 * scale,
                  offset: Offset(0, 4 * scale),
                )
              ],
            ),
            child: Text(
              year,
              style: TextStyle(
                  color: const Color(0xFF909090),
                  fontSize: (isTablet ? 9 : 8) * scale,
                  fontWeight: FontWeight.w700
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTimelineItem(int index, Map<String, dynamic> data, double scale, bool isTablet) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 1. قسم التاريخ
          SizedBox(
            width: (isTablet ? 40 : 45) * scale,
            child: Column(
              children: [
                Text(data['day'],
                    style: TextStyle(
                        fontSize: (isTablet ? 14 : 16) * scale,
                        fontWeight: FontWeight.w600,
                        color: const Color(0xFF0E1A34)
                    )),
                Text(data['month'],
                    style: TextStyle(
                        fontSize: (isTablet ? 11 : 12) * scale,
                        color: const Color(0xFF8A94A6),
                        fontWeight: FontWeight.w600
                    )),
              ],
            ),
          ),

          SizedBox(width: 12 * scale),

          // 2. قسم الخط والنقطة
          Column(
            children: [
              Container(
                width: 2 * scale,
                height: 12 * scale,
                color: index == 0 ? Colors.transparent : const Color(0xFFE5E7EB),
              ),
              Container(
                width: (isTablet ? 9 : 11) * scale,
                height: (isTablet ? 9 : 11) * scale,
                decoration: BoxDecoration(
                  color: data['dotColor'],
                  shape: BoxShape.circle,
                ),
              ),
              Expanded(
                child: Container(
                  width: 2 * scale,
                  color: index == timelineData.length - 1
                      ? Colors.transparent
                      : const Color(0xFFE5E7EB),
                ),
              ),
            ],
          ),

          SizedBox(width: 16 * scale),

          // 3. كارت التفاصيل
          Expanded(
            child: Container(
              margin: EdgeInsets.only(bottom: (isTablet ? 18 : 24) * scale),
              padding: EdgeInsets.all((isTablet ? 12 : 16) * scale),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14 * scale),
                border: Border.all(color: const Color(0xFFCDCDCD), width: .5 * scale),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.04),
                    blurRadius: 10 * scale,
                    offset: Offset(0, 4 * scale),
                  )
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        padding: EdgeInsets.symmetric(horizontal: 8 * scale, vertical: 4 * scale),
                        decoration: BoxDecoration(
                          color: const Color(0xFFF1F5F9),
                          borderRadius: BorderRadius.circular(6 * scale),
                        ),
                        child: Text(
                          data['type'],
                          style: TextStyle(
                              fontSize: (isTablet ? 7.5 : 8) * scale,
                              fontWeight: FontWeight.w700,
                              color: const Color(0xFF2563EB)
                          ),
                        ),
                      ),
                      Text(
                        data['year'],
                        style: TextStyle(
                            color: const Color(0xFF94A3B8),
                            fontSize: (isTablet ? 11 : 12) * scale,
                            fontWeight: FontWeight.w500
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 12 * scale),
                  Text(
                    data['title'],
                    style: TextStyle(
                        fontSize: (isTablet ? 12.5 : 13) * scale,
                        fontWeight: FontWeight.bold,
                        color: const Color(0xFF0E1A34)
                    ),
                  ),
                  SizedBox(height: 2 * scale),
                  Text(
                    data['subtitle'],
                    style: TextStyle(
                        fontSize: (isTablet ? 11.5 : 12) * scale,
                        color: const Color(0xFF8A94A6),
                        fontWeight: FontWeight.w600
                    ),
                  ),
                  if (data['notes'].toString().isNotEmpty) ...[
                    SizedBox(height: 12 * scale),
                    Container(
                      width: double.infinity,
                      padding: EdgeInsets.all(10 * scale),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF8FAFC),
                        borderRadius: BorderRadius.circular(6 * scale),
                        border: Border.all(color: const Color(0xFFCDCDCD), width: .1 * scale),
                      ),
                      child: Text(
                        data['notes'],
                        style: TextStyle(
                            fontSize: (isTablet ? 11 : 12) * scale,
                            color: const Color(0xFF8A94A6),
                            fontWeight: FontWeight.w500,
                            fontStyle: FontStyle.italic,
                            height: 1.4
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}