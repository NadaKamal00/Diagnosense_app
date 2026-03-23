import 'package:application/bottom_nav_bar/Tasks/task_detailes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import '../_navigation_menu.dart';

class TaskScreen extends StatelessWidget {
  const TaskScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // نفس الحسابات اللي اعتمدناها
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
            onPressed: () {
              Navigator.of(context, rootNavigator: true).pushAndRemoveUntil(
                MaterialPageRoute(builder: (context) => const NavigationMenu()),
                    (route) => false,
              );
            },
          ),
        ),
        title: Text(
          'Tasks',
          style: TextStyle(
            color: const Color(0xFF0E1A34),
            fontWeight: FontWeight.w600,
            fontSize: 18 * scaleFactor,
          ),
        ),
        centerTitle: true,
        automaticallyImplyLeading: false,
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
            child: ListView(
              padding: EdgeInsets.symmetric(
                  horizontal: (isTablet ? 24 : 20) * scaleFactor,
                  vertical: 25 * scaleFactor
              ),
              children: [
                _buildTaskCard(
                  context,
                  scaleFactor,
                  title: "HbA1c Test",
                  subtitle: "Measure average blood sugar.",
                  dueDate: "Apr 15",
                  isPriority: true,
                  isCompleted: false,
                  destination: const TaskDetailsScreen(
                    title: "HbA1c Test",
                    dueDate: "Apr 15",
                    description: "Measure average blood sugar over the past 3 months.",
                  ),
                ),
                SizedBox(height: 16 * scaleFactor),
                _buildTaskCard(
                  context,
                  scaleFactor,
                  title: "Nephrology Follow-up",
                  subtitle: "Schedule appointment.",
                  dueDate: "Apr 20",
                  isPriority: false,
                  isCompleted: false,
                  destination: const TaskDetailsScreen(
                    title: "Nephrology Follow-up",
                    dueDate: "Apr 20",
                    description: "Schedule appointment for kidney function follow-up.",
                  ),
                ),
                SizedBox(height: 16 * scaleFactor),
                _buildTaskCard(
                  context,
                  scaleFactor,
                  title: "Daily Glucose Log",
                  subtitle: "Log morning levels",
                  dueDate: "Today",
                  isPriority: false,
                  isCompleted: true,
                  destination: const TaskDetailsScreen(
                    title: "Daily Glucose Log",
                    dueDate: "Today",
                    description: "Log your blood glucose levels every morning before breakfast.",
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTaskCard(
      BuildContext context,
      double scale, {
        required String title,
        required String subtitle,
        required String dueDate,
        bool isPriority = false,
        bool isCompleted = false,
        required Widget destination,
      }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14 * scale),
        border: Border.all(color: const Color(0xFFCDCDCD), width: .5 * scale),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 10 * scale,
            offset: Offset(0, 5 * scale),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(14 * scale),
          onTap: () {
            Navigator.of(context, rootNavigator: true).push(
              MaterialPageRoute(builder: (context) => destination),
            );
          },
          child: Padding(
            padding: EdgeInsets.all(16.0 * scale),
            child: Column(
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(
                      isCompleted ? Icons.check_circle : Icons.circle_outlined,
                      color: isCompleted ? Colors.green : Colors.grey[300],
                      size: 20 * scale,
                    ),
                    SizedBox(width: 10 * scale),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            title,
                            style: TextStyle(
                              fontSize: 13 * scale,
                              fontWeight: FontWeight.w600,
                              color: const Color(0xFF0E1A34),
                              decoration: isCompleted ? TextDecoration.lineThrough : null,
                            ),
                          ),
                          SizedBox(height: 4 * scale),
                          Text(
                            subtitle,
                            style: TextStyle(
                              color: const Color(0xFF939393),
                              fontSize: 11 * scale,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ),
                    if (isPriority)
                      _buildPriorityBadge(scale),
                  ],
                ),
                SizedBox(height: 15 * scale),
                Row(
                  children: [
                    SizedBox(width: 30 * scale),
                    _buildSmallIconText(scale, 'assets/Icons/clock.svg', "Due $dueDate"),
                    SizedBox(width: 15 * scale),
                    _buildSmallIconText(scale, 'assets/Icons/calender.svg', "Dr.Ordered"),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildPriorityBadge(double scale) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12 * scale, vertical: 4 * scale),
      decoration: BoxDecoration(
        color: const Color(0xFFFFEBEE),
        borderRadius: BorderRadius.circular(6 * scale),
        border: Border.all(color: const Color(0xFFFF6C6C), width: .5 * scale),
      ),
      child: Text(
        "PRIORITY",
        style: TextStyle(
            color: const Color(0xFFFF3F3F),
            fontSize: 10 * scale,
            fontWeight: FontWeight.w700
        ),
      ),
    );
  }

  Widget _buildSmallIconText(double scale, String iconPath, String label) {
    return Row(
      children: [
        SvgPicture.asset(
          iconPath,
          width: 13 * scale,
          colorFilter: const ColorFilter.mode(Color(0xFF939393), BlendMode.srcIn),
        ),
        SizedBox(width: 5 * scale),
        Text(
          label,
          style: TextStyle(
              color: const Color(0xFF939393),
              fontSize: 11 * scale,
              fontWeight: FontWeight.w500
          ),
        ),
      ],
    );
  }
}