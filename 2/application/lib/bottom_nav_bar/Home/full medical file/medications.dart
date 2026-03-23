import 'package:flutter/material.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:flutter_svg/flutter_svg.dart';

class MedicationsScreen extends StatefulWidget {
  const MedicationsScreen({super.key});

  @override
  State<MedicationsScreen> createState() => _MedicationsScreenState();
}

class _MedicationsScreenState extends State<MedicationsScreen> {
  final List<Map<String, dynamic>> allMedications = [
    {'name': 'Metformin', 'dosage': '500mg', 'sig': 'Twice daily', 'status': 'ACTIVE'},
    {'name': 'Lisinopril', 'dosage': '10mg', 'sig': 'Once daily', 'status': 'ACTIVE'},
    {'name': 'Vitamin D3', 'dosage': '1000 IU', 'sig': 'Once daily', 'status': 'ACTIVE'},
  ];

  List<Map<String, dynamic>> filteredMedications = [];

  @override
  void initState() {
    super.initState();
    filteredMedications = allMedications;
  }

  void _runSearch(String enteredKeyword) {
    List<Map<String, dynamic>> results = [];
    if (enteredKeyword.isEmpty) {
      results = allMedications;
    } else {
      results = allMedications
          .where((med) => med['name'].toLowerCase().contains(enteredKeyword.toLowerCase()))
          .toList();
    }
    setState(() {
      filteredMedications = results;
    });
  }

  @override
  Widget build(BuildContext context) {
    // 1. حساب الـ scaleFactor (السيستم المعتمد للـ Responsive)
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
          'Medications',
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
              vertical: (isTablet ? 10 : 15) * scaleFactor,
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
                  hintText: 'Search medications...',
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
            child: filteredMedications.isNotEmpty
                ? ListView.builder(
              padding: EdgeInsets.symmetric(horizontal: (isTablet ? 24 : 20) * scaleFactor),
              itemCount: filteredMedications.length,
              itemBuilder: (context, index) => _buildMedicationCard(
                name: filteredMedications[index]['name'],
                dosage: filteredMedications[index]['dosage'],
                sig: filteredMedications[index]['sig'],
                status: filteredMedications[index]['status'],
                scale: scaleFactor,
                isTablet: isTablet,
              ),
            )
                : Center(
              child: Text(
                  "No medications found",
                  style: TextStyle(fontSize: 14 * scaleFactor, color: Colors.grey)
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMedicationCard({
    required String name,
    required String dosage,
    required String sig,
    required String status,
    required double scale,
    required bool isTablet,
  }) {
    return Container(
      margin: EdgeInsets.only(bottom: (isTablet ? 10 : 12) * scale),
      padding: EdgeInsets.symmetric(
        horizontal: (isTablet ? 14 : 16) * scale,
        vertical: (isTablet ? 12 : 16) * scale,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12 * scale),
        border: Border.all(
            color: const Color(0xFFCDCDCD).withOpacity(0.4),
            width: 0.5 * scale
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.02),
            blurRadius: 8 * scale,
            offset: Offset(0, 3 * scale),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              /// Icon
              Container(
                padding: EdgeInsets.all((isTablet ? 8 : 10) * scale),
                decoration: BoxDecoration(
                  color: const Color(0xFFF3F4F6),
                  borderRadius: BorderRadius.circular(8 * scale),
                ),
                child: Icon(
                  Symbols.pill,
                  color: const Color(0xFF3A80F5),
                  size: (isTablet ? 22 : 26) * scale,
                ),
              ),
              SizedBox(width: 12 * scale),

              /// Name + Dosage
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      name,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: (isTablet ? 13 : 15) * scale,
                        color: const Color(0xFF0E1A34),
                      ),
                    ),
                    SizedBox(height: 2 * scale),
                    Text(
                      dosage,
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        color: const Color(0xFF8A94A6),
                        fontSize: (isTablet ? 11 : 13) * scale,
                      ),
                    ),
                  ],
                ),
              ),

              /// Time Icon Container
              Container(
                alignment: Alignment.center,
                width: (isTablet ? 30 : 36) * scale,
                height: (isTablet ? 24 : 28) * scale,
                decoration: BoxDecoration(
                  color: const Color(0xFFF3F4F6),
                  borderRadius: BorderRadius.circular(6 * scale),
                ),
                child: Icon(
                  Icons.access_time,
                  color: const Color(0xFF939393),
                  size: (isTablet ? 15 : 18) * scale,
                ),
              ),
            ],
          ),

          SizedBox(height: (isTablet ? 12 : 15) * scale),

          /// SIG Container (Info Section)
          Container(
            padding: EdgeInsets.symmetric(
              horizontal: 12 * scale,
              vertical: (isTablet ? 8 : 10) * scale,
            ),
            decoration: BoxDecoration(
              color: const Color(0xFFF8FAFF), // خلفية أفتح قليلاً للـ SIG
              borderRadius: BorderRadius.circular(8 * scale),
              border: Border.all(color: const Color(0xFFE5E7EB), width: 0.5 * scale),
            ),
            child: Row(
              children: [
                Text(
                  "SIG  ",
                  style: TextStyle(
                    fontWeight: FontWeight.w900,
                    fontSize: (isTablet ? 10 : 11) * scale,
                    color: const Color(0xFF0E1A34),
                  ),
                ),
                Expanded(
                  child: Text(
                    sig,
                    style: TextStyle(
                      fontWeight: FontWeight.w700,
                      color: const Color(0xFF8A94A6),
                      fontSize: (isTablet ? 10 : 11) * scale,
                    ),
                  ),
                ),
                Icon(Icons.circle, color: const Color(0xFF22C55E), size: 6 * scale),
                SizedBox(width: 6 * scale),
                Text(
                  status,
                  style: TextStyle(
                    color: const Color(0xFF22C55E),
                    fontWeight: FontWeight.bold,
                    fontSize: (isTablet ? 10 : 11) * scale,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}