import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class MedicalHistoryScreen extends StatefulWidget {
  const MedicalHistoryScreen({super.key});

  @override
  State<MedicalHistoryScreen> createState() => _MedicalHistoryScreenState();
}

class _MedicalHistoryScreenState extends State<MedicalHistoryScreen> {
  final List<Map<String, dynamic>> allHistory = [
    {
      'title': 'Hospital Discharge Summary.pdf',
      'date': 'Nov 12, 2023',
      'size': '2.4 MB',
      'type': 'PDF',
      'typeColor': const Color(0xFFFFEBEE),
      'textColor': const Color(0xFFEF5350),
    },
    {
      'title': 'Type 2 Diabetes Diagnosis.pdf',
      'date': 'Jan 10, 2022',
      'size': '1.1 MB',
      'type': 'PDF',
      'typeColor': const Color(0xFFFFEBEE),
      'textColor': const Color(0xFFEF5350),
    },
    {
      'title': 'Allergy Panel Results.pdf',
      'date': 'Mar 20, 2018',
      'size': '3.2 MB',
      'type': 'PDF',
      'typeColor': const Color(0xFFFFEBEE),
      'textColor': const Color(0xFFEF5350),
    },
    {
      'title': 'Knee Surgery Operative Report.doc',
      'date': 'Aug 15, 2019',
      'size': '850 KB',
      'type': 'DOC',
      'typeColor': const Color(0xFFF5F5F5),
      'textColor': const Color(0xFF757575),
    },
  ];

  List<Map<String, dynamic>> filteredHistory = [];

  @override
  void initState() {
    super.initState();
    filteredHistory = allHistory;
  }

  void _runSearch(String enteredKeyword) {
    List<Map<String, dynamic>> results = [];
    if (enteredKeyword.isEmpty) {
      results = allHistory;
    } else {
      results = allHistory
          .where((item) =>
          item['title'].toLowerCase().contains(enteredKeyword.toLowerCase()))
          .toList();
    }
    setState(() {
      filteredHistory = results;
    });
  }

  void _showOptions(BuildContext context, Offset tapPosition, String title, double scaleFactor) async {
    final RenderBox overlay = Overlay.of(context).context.findRenderObject() as RenderBox;

    final List<PopupMenuItem<String>> menuItems = [
      PopupMenuItem(
        value: 'preview',
        child: Row(
          children: [
            Icon(Icons.visibility_outlined, size: 20 * scaleFactor, color: const Color(0xFF3B82F6)),
            SizedBox(width: 10 * scaleFactor),
            Text("Preview", style: TextStyle(fontSize: 14 * scaleFactor, fontWeight: FontWeight.w500)),
          ],
        ),
      ),
      PopupMenuItem(
        value: 'download',
        child: Row(
          children: [
            Icon(Icons.file_download_outlined, size: 20 * scaleFactor, color: const Color(0xFF3B82F6)),
            SizedBox(width: 10 * scaleFactor),
            Text("Download", style: TextStyle(fontSize: 14 * scaleFactor, fontWeight: FontWeight.w500)),
          ],
        ),
      ),
    ];

    await showMenu<String>(
      context: context,
      position: RelativeRect.fromRect(
        tapPosition & const Size(40, 40),
        Offset.zero & overlay.size,
      ),
      items: menuItems,
      elevation: 8,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12 * scaleFactor)),
    );
    // يمكنك إضافة الـ Logic الخاص بالضغط هنا
  }

  @override
  Widget build(BuildContext context) {
    // تطبيق المعادلة المعتمدة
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
          'Medical History',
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
          // Search Bar
          Padding(
            padding: EdgeInsets.symmetric(
              horizontal: (isTablet ? 24 : 20) * scaleFactor,
              vertical: 15 * scaleFactor,
            ),
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12 * scaleFactor),
                border: Border.all(color: const Color(0xFFE5E7EB), width: 0.8 * scaleFactor),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFFC9C9C9).withOpacity(0.15),
                    blurRadius: 10 * scaleFactor,
                    offset: Offset(0, 4 * scaleFactor),
                  ),
                ],
              ),
              child: TextField(
                onChanged: (value) => _runSearch(value),
                style: TextStyle(fontSize: 14 * scaleFactor),
                decoration: InputDecoration(
                  hintText: 'Search history...',
                  hintStyle: TextStyle(
                      color: const Color(0xFF9CA3AF),
                      fontSize: 13 * scaleFactor
                  ),
                  prefixIcon: Padding(
                    padding: EdgeInsets.all(12.0 * scaleFactor),
                    child: SvgPicture.asset(
                      'assets/Icons/search.svg',
                      width: 18 * scaleFactor,
                      colorFilter: const ColorFilter.mode(Color(0xFF9CA3AF), BlendMode.srcIn),
                    ),
                  ),
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.symmetric(vertical: 15 * scaleFactor),
                ),
              ),
            ),
          ),

          SizedBox(height: 5 * scaleFactor),

          Expanded(
            child: filteredHistory.isNotEmpty
                ? ListView.builder(
              padding: EdgeInsets.symmetric(
                  horizontal: (isTablet ? 24 : 20) * scaleFactor
              ),
              itemCount: filteredHistory.length,
              itemBuilder: (context, index) => _buildHistoryCard(filteredHistory[index], scaleFactor),
            )
                : Center(
              child: Text(
                  "No history found",
                  style: TextStyle(fontSize: 14 * scaleFactor, color: Colors.grey)
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHistoryCard(Map<String, dynamic> item, double scaleFactor) {
    return Container(
      margin: EdgeInsets.only(bottom: 15 * scaleFactor),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14 * scaleFactor),
        border: Border.all(color: const Color(0xFFCDCDCD), width: .5 * scaleFactor),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.02),
            blurRadius: 8 * scaleFactor,
            offset: Offset(0, 2 * scaleFactor),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(14 * scaleFactor),
          onTapDown: (details) => _showOptions(context, details.globalPosition, item['title'], scaleFactor),
          child: Padding(
            padding: EdgeInsets.all(16 * scaleFactor),
            child: Row(
              children: [
                /// Types Icon Badge
                Container(
                  width: 52 * scaleFactor,
                  height: 38 * scaleFactor,
                  decoration: BoxDecoration(
                    color: item['typeColor'],
                    borderRadius: BorderRadius.circular(6 * scaleFactor),
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    item['type'],
                    style: TextStyle(
                      color: item['textColor'],
                      fontWeight: FontWeight.bold,
                      fontSize: 11 * scaleFactor,
                    ),
                  ),
                ),

                SizedBox(width: 15 * scaleFactor),

                /// Text Details
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item['title'],
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 13.5 * scaleFactor,
                          color: const Color(0xFF0E1A34),
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                      SizedBox(height: 4 * scaleFactor),
                      Text(
                        "${item['date']} • ${item['size']}",
                        style: TextStyle(
                          color: const Color(0xFF8A94A6),
                          fontSize: 11.5 * scaleFactor,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),

                /// More Options Icon
                Icon(
                    Icons.more_vert,
                    color: const Color(0xFF8A94A6),
                    size: 22 * scaleFactor
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}