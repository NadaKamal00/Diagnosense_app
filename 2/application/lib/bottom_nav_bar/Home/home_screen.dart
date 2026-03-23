import 'package:application/bottom_nav_bar/Home/full%20medical%20file/medical_file.dart';
import 'package:application/bottom_nav_bar/Home/history/history.dart';
import 'package:application/bottom_nav_bar/Home/lab%20results/lap_reports.dart';
import 'package:application/bottom_nav_bar/Home/notifications/notifications.dart';
import 'package:application/bottom_nav_bar/Home/radiology/radiology.dart';
import 'package:application/bottom_nav_bar/Tasks/task_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import '../Settings/notifications_settings.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final double screenWidth = MediaQuery.of(context).size.width;
    final bool isTablet = screenWidth >= 600;
    final double scaleFactor = isTablet ? (screenWidth / 500) : (screenWidth / 375);

    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: BoxConstraints(maxWidth: isTablet ? 450 * scaleFactor : screenWidth),
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              padding: EdgeInsets.symmetric(horizontal: isTablet? 5 * scaleFactor : 20 * scaleFactor),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 20 * scaleFactor),

                  /// --- Header (Hello, Menna!) ---
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Hello, Menna!',
                            style: TextStyle(
                              fontSize: 20 * scaleFactor,
                              fontWeight: FontWeight.bold,
                              color: const Color(0xFF0E1A34),
                            ),
                          ),
                          Text(
                            'Welcome back.',
                            style: TextStyle(
                              fontSize: 14 * scaleFactor,
                              color: const Color(0xFF8A94A6),
                            ),
                          ),
                        ],
                      ),
                      _buildNotificationIcon(context, scaleFactor),
                    ],
                  ),

                  SizedBox(height: 32 * scaleFactor),

                  /// --- Upcoming Tasks Card ---
                  _buildUpcomingTasksCard(context, scaleFactor),

                  SizedBox(height: 25 * scaleFactor),

                  /// --- Next Visit (Gradient Card) ---
                  _buildNextVisitCard(scaleFactor),

                  SizedBox(height: 30 * scaleFactor),

                  /// --- Medical File Title ---
                  Text(
                    'Medical File',
                    style: TextStyle(
                      fontSize: 18 * scaleFactor,
                      fontWeight: FontWeight.w600,
                      color: const Color(0xFF0E1A34),
                    ),
                  ),

                  SizedBox(height: 15 * scaleFactor),

                  /// Medical Items Row (History, Lab, Radiology)
                  Row(
                    children: [
                      Expanded(
                        child: _buildMedicalItem(
                          context, 'History', 'assets/Icons/history.svg',
                          const Color(0xFFE4ECFF), const Color(0xFF3B82F6),
                          scaleFactor,
                              () => Navigator.of(context, rootNavigator: true).push(
                            MaterialPageRoute(builder: (context) => const MedicalHistoryScreen()),
                          ),
                        ),
                      ),
                      SizedBox(width: 12 * scaleFactor),
                      Expanded(
                        child: _buildMedicalItem(
                          context, 'Lab Results', 'assets/Icons/lap-reports.svg',
                          const Color(0xFFCCFFD6), const Color(0xFF34A853),
                          scaleFactor,
                              () => Navigator.of(context, rootNavigator: true).push(
                            MaterialPageRoute(builder: (context) => const LabResultsScreen()),
                          ),
                        ),
                      ),
                      SizedBox(width: 12 * scaleFactor),
                      Expanded(
                        child: _buildMedicalItem(
                          context, 'Radiology', 'assets/Icons/radiology.svg',
                          const Color(0xFFE4ECFF), const Color(0xFFB93815),
                          scaleFactor,
                              () => Navigator.of(context, rootNavigator: true).push(
                            MaterialPageRoute(builder: (context) => const RadiologyScreen()),
                          ),                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: 15 * scaleFactor),

                  /// View Full Medical File Button
                  _buildFullFileButton(context, scaleFactor),

                  SizedBox(height: 30 * scaleFactor),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  /// --- الميثودز الخاصة بكِ مع تعديلات الـ Scale Factor ---

  Widget _buildNotificationIcon(BuildContext context, double scale) {
    return IconButton(
      onPressed: () => Navigator.of(context, rootNavigator: true).push(
        MaterialPageRoute(builder: (context) => const NotificationsScreen()),
      ),
      constraints: const BoxConstraints(),
      padding: EdgeInsets.zero,
      icon: Stack(
        clipBehavior: Clip.none,
        children: [
          SvgPicture.asset(
            'assets/Icons/notification.svg',
            width: 22 * scale,
            height: 22 * scale,
            colorFilter: const ColorFilter.mode(Color(0xFF667085), BlendMode.srcIn),
          ),
          Positioned(
            right: -2 * scale,
            top: -4 * scale,
            child: Container(
              width: 8 * scale,
              height: 8 * scale,
              decoration: BoxDecoration(
                color: const Color(0xFFF79009),
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white, width: 1.2 * scale),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildUpcomingTasksCard(BuildContext context, double scale) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(15 * scale),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16 * scale),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10 * scale,
            offset: Offset(0, 4 * scale),
          ),
        ],
        border: Border.all(color: const Color(0xFFD9D9D9), width: 0.5 * scale),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Upcoming Tasks',
                style: TextStyle(
                  fontSize: 18 * scale,
                  fontWeight: FontWeight.bold,
                  color: const Color(0xFF0E1A34),
                ),
              ),
              TextButton(
                onPressed: () => Navigator.of(context).push(MaterialPageRoute(builder: (context) => const TaskScreen())),
                child: Text(
                  'View All',
                  style: TextStyle(color: const Color(0xFF3A80F5), fontSize: 15 * scale),
                ),
              ),
            ],
          ),
          SizedBox(height: 8 * scale),
          Container(
            padding: EdgeInsets.all(12 * scale),
            decoration: BoxDecoration(
              color: const Color(0xFFEBF1FF),
              borderRadius: BorderRadius.circular(10 * scale),
            ),
            child: Row(
              children: [
                Container(
                  padding: EdgeInsets.all(8 * scale),
                  width: 36 * scale,
                  height: 36 * scale,
                  decoration: const BoxDecoration(color: Color(0xFFCDDCFF), shape: BoxShape.circle),
                  child: SvgPicture.asset(
                    'assets/Icons/document.svg',
                    colorFilter: const ColorFilter.mode(Color(0xFF2563EB), BlendMode.srcIn),
                  ),
                ),
                SizedBox(width: 12 * scale),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Blood Test', style: TextStyle(fontSize: 14 * scale, fontWeight: FontWeight.bold)),
                    Text('Due: Tomorrow, 9:00 AM', style: TextStyle(fontSize: 12 * scale, color: const Color(0xFF8A94A6))),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNextVisitCard(double scale) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(20 * scale),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF3A80F5), Color(0xFF2B65D9)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16 * scale),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF74A9FF).withOpacity(0.4),
            blurRadius: 20 * scale,
            offset: Offset(0, 8 * scale),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Next Visit', style: TextStyle(color: Colors.white70, fontSize: 18 * scale, fontWeight: FontWeight.w600)),
          SizedBox(height: 8 * scale),
          Text('Dr. Ahmed', style: TextStyle(color: Colors.white, fontSize: 20 * scale, fontWeight: FontWeight.bold)),
          Text('Cardiology Specialist', style: TextStyle(color: Colors.white.withOpacity(0.8), fontSize: 12 * scale)),
          SizedBox(height: 18 * scale),
          Container(
            padding: EdgeInsets.all(15 * scale),
            decoration: BoxDecoration(color: Colors.white.withOpacity(0.15), borderRadius: BorderRadius.circular(10 * scale)),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildVisitInfo('Date', '25 Dec. 2023', scale),
                _buildVisitInfo('Time', '10:30 AM', scale),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildVisitInfo(String label, String value, double scale) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: TextStyle(color: Colors.white70, fontSize: 12 * scale)),
        Text(value, style: TextStyle(color: Colors.white, fontSize: 14 * scale, fontWeight: FontWeight.w600)),
      ],
    );
  }

  Widget _buildMedicalItem(BuildContext context, String title, String svgPath, Color bgColor, Color iconColor, double scale, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: 4 * scale,
          vertical: 15 * scale,
        ),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14 * scale),
          border: Border.all(color: const Color(0xFFCDCDCD).withOpacity(0.5), width: 0.5 * scale),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.03),
              blurRadius: 8 * scale,
              offset: Offset(0, 4 * scale),
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: EdgeInsets.all(10 * scale),
              width: 44 * scale,
              height: 44 * scale,
              decoration: BoxDecoration(color: bgColor, shape: BoxShape.circle),
              child: SvgPicture.asset(
                svgPath,
                colorFilter: ColorFilter.mode(iconColor, BlendMode.srcIn),
              ),
            ),
            SizedBox(height: 10 * scale),
            Text(
              title,
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                  fontSize: 12 * scale,
                  fontWeight: FontWeight.w600,
                  color: const Color(0xFF2D2D2D)
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFullFileButton(BuildContext context, double scale) {
    return GestureDetector(
      onTap: () => Navigator.of(context, rootNavigator: true).push(MaterialPageRoute(builder: (context) => const MedicalFilesScreen())),
      child: Container(
        width: double.infinity,
        height: 50 * scale,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12 * scale),
          border: Border.all(color: const Color(0xFFCDCDCD).withOpacity(0.5), width: 0.5 * scale),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.03),
              blurRadius: 8 * scale,
              offset: Offset(0, 4 * scale),
            ),
          ],
        ),
        child: Center(
          child: Text(
            'View Full Medical File',
            style: TextStyle(
                color: const Color(0xFF3B82F6),
                fontWeight: FontWeight.w600,
                fontSize: 14 * scale
            ),
          ),
        ),
      ),
    );
  }
}