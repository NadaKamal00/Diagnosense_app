import 'package:application/bottom_nav_bar/Home/lab%20results/view_report_details.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class LabResultsScreen extends StatefulWidget {
  const LabResultsScreen({super.key});

  @override
  State<LabResultsScreen> createState() => _LabResultsScreenState();
}

class _LabResultsScreenState extends State<LabResultsScreen> {
  final List<Map<String, dynamic>> allReports = [
    {
      'title': 'Complete Blood Count (CBC)',
      'doctor': 'Dr.Ahmed',
      'date': 'Nov 15, 2023',
      'iconColor': const Color(0xFFDCFCE7),
      'icon': Icons.description_outlined,
    },
    {
      'title': 'Lipid Panel Assessment.pdf',
      'doctor': 'Dr.Ahmed',
      'date': 'Nov 15, 2023',
      'iconColor': const Color(0xFFFFF7ED),
      'icon': Icons.insert_drive_file_outlined,
    },
    {
      'title': 'Thyroid Function Test',
      'doctor': 'Dr.Ahmed',
      'date': '2023-10-22',
      'iconColor': const Color(0xFFDCFCE7),
      'icon': Icons.description_outlined,
    },
  ];

  List<Map<String, dynamic>> filteredReports = [];

  @override
  void initState() {
    super.initState();
    filteredReports = allReports;
  }

  void _runSearch(String enteredKeyword) {
    List<Map<String, dynamic>> results = [];
    if (enteredKeyword.isEmpty) {
      results = allReports;
    } else {
      results = allReports
          .where((report) =>
          report['title'].toLowerCase().contains(enteredKeyword.toLowerCase()))
          .toList();
    }
    setState(() {
      filteredReports = results;
    });
  }

  @override
  Widget build(BuildContext context) {
    // تطبيق السيستم المعتمد
    final double screenWidth = MediaQuery.of(context).size.width;
    final bool isTablet = screenWidth >= 600;
    final double scaleFactor = isTablet ? (screenWidth / 500) : (screenWidth / 375);

    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FE),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        toolbarHeight: 56 * scaleFactor,
        leadingWidth: (isTablet ? 90 : 70) * scaleFactor,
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
          'Lab Reports',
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
          /// --- Search Bar ---
          Padding(
            padding: EdgeInsets.symmetric(
              horizontal: (isTablet ? 24 : 20) * scaleFactor,
              vertical: 10 * scaleFactor,
            ),
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12 * scaleFactor),
                border: Border.all(color: const Color(0xFFE5E7EB), width: .8 * scaleFactor),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFFC9C9C9).withOpacity(0.15),
                    blurRadius: 8 * scaleFactor,
                    offset: Offset(0, 4 * scaleFactor),
                  ),
                ],
              ),
              child: TextField(
                onChanged: (value) => _runSearch(value),
                style: TextStyle(fontSize: 14 * scaleFactor),
                decoration: InputDecoration(
                  hintText: 'Search report files...',
                  hintStyle: TextStyle(
                    color: const Color(0xFF9CA3AF),
                    fontSize: 13 * scaleFactor,
                  ),
                  prefixIcon: Padding(
                    padding: EdgeInsets.all(12.0 * scaleFactor),
                    child: SvgPicture.asset(
                      'assets/Icons/search.svg',
                      width: 18 * scaleFactor,
                      colorFilter: const ColorFilter.mode(
                        Color(0xFF9CA3AF),
                        BlendMode.srcIn,
                      ),
                    ),
                  ),
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.symmetric(vertical: 15 * scaleFactor),
                ),
              ),
            ),
          ),

          SizedBox(height: 10 * scaleFactor),

          /// --- List of Reports ---
          Expanded(
            child: filteredReports.isNotEmpty
                ? ListView.builder(
              padding: EdgeInsets.symmetric(
                horizontal: (isTablet ? 24 : 20) * scaleFactor,
              ),
              itemCount: filteredReports.length,
              itemBuilder: (context, index) => _buildLabCard(
                context,
                scaleFactor,
                isTablet,
                title: filteredReports[index]['title'],
                doctor: filteredReports[index]['doctor'],
                date: filteredReports[index]['date'],
                iconColor: filteredReports[index]['iconColor'],
                icon: filteredReports[index]['icon'],
                onView: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => const ViewReportDetailsScreen(),
                    ),
                  );
                },
              ),
            )
                : Center(
              child: Text(
                'No results found',
                style: TextStyle(fontSize: 16 * scaleFactor, color: Colors.grey),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLabCard(
      BuildContext context,
      double scaleFactor,
      bool isTablet, {
        required String title,
        required String doctor,
        required String date,
        required Color iconColor,
        required IconData icon,
        required VoidCallback onView,
      }) {
    return Container(
      margin: EdgeInsets.only(bottom: 15 * scaleFactor),
      padding: EdgeInsets.all(16 * scaleFactor),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14 * scaleFactor),
        border: Border.all(color: const Color(0xFFE5E7EB), width: .8 * scaleFactor),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 8 * scaleFactor,
            offset: Offset(0, 4 * scaleFactor),
          ),
        ],
      ),
      child: Row(
        children: [
          /// --- Icon Container ---
          Container(
            padding: EdgeInsets.all(12 * scaleFactor),
            decoration: BoxDecoration(
                color: iconColor,
                shape: BoxShape.circle
            ),
            child: Icon(
              icon,
              color: iconColor == const Color(0xFFDCFCE7)
                  ? const Color(0xFF22C55E)
                  : const Color(0xFFF97316),
              size: 22 * scaleFactor,
            ),
          ),

          SizedBox(width: 15 * scaleFactor),

          /// Text Info
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 13.5 * scaleFactor,
                    color: const Color(0xFF0E1A34),
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                SizedBox(height: 4 * scaleFactor),
                Text(
                  "$doctor • $date",
                  style: TextStyle(
                    color: const Color(0xFF8A94A6),
                    fontSize: 11 * scaleFactor,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),

          SizedBox(width: 10 * scaleFactor),

          /// --- View Button ---
          SizedBox(
            height: 34 * scaleFactor,
            child: OutlinedButton(
              onPressed: onView,
              style: OutlinedButton.styleFrom(
                backgroundColor: const Color(0xFFF3F4F6).withOpacity(0.5),
                side: BorderSide(color: const Color(0xFFCDCDCD), width: .5 * scaleFactor),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8 * scaleFactor),
                ),
                padding: EdgeInsets.symmetric(horizontal: 16 * scaleFactor),
              ),
              child: Text(
                'View',
                style: TextStyle(
                  fontSize: 12 * scaleFactor,
                  fontWeight: FontWeight.w600,
                  color: const Color(0xFF0E1A34),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}