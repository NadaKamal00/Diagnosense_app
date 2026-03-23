import 'package:flutter/material.dart';
import 'package:material_symbols_icons/symbols.dart';

// استيراد الصفحات الخاصة بكِ
import 'package:application/bottom_nav_bar/Home/full%20medical%20file/timeline.dart';
import 'package:application/bottom_nav_bar/Home/history/history.dart';
import 'package:application/bottom_nav_bar/Home/lab%20results/lap_reports.dart';
import 'package:application/bottom_nav_bar/Settings/profile.dart';
import '../radiology/radiology.dart';
import 'medications.dart';

class MedicalFilesScreen extends StatelessWidget {
  const MedicalFilesScreen({super.key});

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
          'My Medical Files',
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
            thickness: 1.5 * scaleFactor,
            color: const Color(0xFFD5D5D5),
            indent: 40 * scaleFactor,
            endIndent: 40 * scaleFactor,
          ),
          SizedBox(height: 10 * scaleFactor),
          Expanded(
            child: ListView(
              padding: EdgeInsets.symmetric(
                horizontal: (isTablet ? 24 : 20) * scaleFactor,
                vertical: 10 * scaleFactor,
              ),
              children: [
                _buildFileCategoryCard(
                  context,
                  scaleFactor,
                  isTablet,
                  title: 'Personal Info',
                  subtitle: 'Demographics, Insurance',
                  icon: Symbols.person,
                  iconColor: const Color(0xFF2563EB),
                  onTap: () => Navigator.of(context).push(
                    MaterialPageRoute(builder: (_) => const ProfileScreen()),
                  ),
                ),
                _buildFileCategoryCard(
                  context,
                  scaleFactor,
                  isTablet,
                  title: 'Medical History',
                  subtitle: 'Summaries, Referrals, Notes',
                  icon: Symbols.medical_services,
                  iconColor: const Color(0xFF3A80F5),
                  onTap: () => Navigator.of(context).push(
                    MaterialPageRoute(builder: (_) => const MedicalHistoryScreen()),
                  ),
                ),
                _buildFileCategoryCard(
                  context,
                  scaleFactor,
                  isTablet,
                  title: 'Medications',
                  subtitle: 'Active prescriptions',
                  icon: Symbols.pill,
                  iconColor: const Color(0xFF3A80F5),
                  onTap: () => Navigator.of(context).push(
                    MaterialPageRoute(builder: (_) => const MedicationsScreen()),
                  ),
                ),
                _buildFileCategoryCard(
                  context,
                  scaleFactor,
                  isTablet,
                  title: 'Lab Reports',
                  subtitle: 'Blood work PDFs',
                  icon: Symbols.lab_research,
                  iconColor: const Color(0xFF34A853),
                  onTap: () => Navigator.of(context).push(
                    MaterialPageRoute(builder: (_) => const LabResultsScreen()),
                  ),
                ),
                _buildFileCategoryCard(
                  context,
                  scaleFactor,
                  isTablet,
                  title: 'Radiology Reports',
                  subtitle: 'X-Ray & MRI',
                  icon: Symbols.featured_play_list,
                  iconColor: const Color(0xFFF59E0B),
                  onTap: () => Navigator.of(context).push(
                    MaterialPageRoute(builder: (_) => const RadiologyScreen()),
                  ),
                ),
                _buildFileCategoryCard(
                  context,
                  scaleFactor,
                  isTablet,
                  title: 'Timeline',
                  subtitle: 'Complete visit history',
                  icon: Symbols.schedule,
                  iconColor: const Color(0xFF2563EB),
                  onTap: () => Navigator.of(context).push(
                    MaterialPageRoute(builder: (_) => const VisitTimelineScreen()),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFileCategoryCard(
      BuildContext context,
      double scaleFactor,
      bool isTablet, {
        required String title,
        required String subtitle,
        required IconData icon,
        required Color iconColor,
        required VoidCallback onTap,
      }) {
    return Container(
      margin: EdgeInsets.only(bottom: 14 * scaleFactor),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14 * scaleFactor),
        border: Border.all(
          color: const Color(0xFFCDCDCD).withOpacity(0.4),
          width: 0.8 * scaleFactor,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 10 * scaleFactor,
            offset: Offset(0, 4 * scaleFactor),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(14 * scaleFactor),
          onTap: onTap,
          child: Padding(
            padding: EdgeInsets.all(16 * scaleFactor),
            child: Row(
              children: [
                /// Icon Background
                Container(
                  padding: EdgeInsets.all(12 * scaleFactor),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF3F4F6),
                    borderRadius: BorderRadius.circular(10 * scaleFactor),
                  ),
                  child: Icon(
                    icon,
                    color: iconColor,
                    size: 24 * scaleFactor,
                  ),
                ),

                SizedBox(width: 16 * scaleFactor),

                /// Texts
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        title,
                        style: TextStyle(
                          fontWeight: FontWeight.w700,
                          fontSize: 14.5 * scaleFactor,
                          color: const Color(0xFF0E1A34),
                        ),
                      ),
                      SizedBox(height: 4 * scaleFactor),
                      Text(
                        subtitle,
                        style: TextStyle(
                          color: const Color(0xFF8A94A6),
                          fontSize: 12 * scaleFactor,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),

                /// Forward Arrow
                Icon(
                  Icons.arrow_forward_ios,
                  color: const Color(0xFF2563EB),
                  size: 14 * scaleFactor,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}