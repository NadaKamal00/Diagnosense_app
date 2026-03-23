import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class TaskDetailsScreen extends StatelessWidget {
  final String title;
  final String dueDate;
  final String description;

  const TaskDetailsScreen({
    super.key,
    required this.title,
    required this.dueDate,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    final double screenWidth = MediaQuery.of(context).size.width;
    final bool isTablet = screenWidth >= 600;
    final double scaleFactor =
        isTablet ? (screenWidth / 500) : (screenWidth / 375);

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
          'Task Details',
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
        padding: EdgeInsets.symmetric(
          horizontal: (isTablet ? 24 : 20) * scaleFactor,
          vertical: 10 * scaleFactor,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Divider(
              height: 1,
              thickness: 1.5,
              color: const Color(0xFFD5D5D5),
              indent: (isTablet ? 20 : 40) * scaleFactor,
              endIndent: (isTablet ? 20 : 40) * scaleFactor,
            ),
            SizedBox(height: 25 * scaleFactor),

            // كارت البيانات الأساسية
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(20 * scaleFactor),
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
                    blurRadius: 4 * scaleFactor,
                    offset: Offset(0, 4 * scaleFactor),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  /// Blue Container + Clock Icon
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _buildBadge("DOCTOR ORDERED", scaleFactor),
                      SvgPicture.asset(
                        'assets/Icons/clock.svg',
                        width: 20 * scaleFactor,
                        colorFilter: const ColorFilter.mode(
                          Color(0xFF2563EB),
                          BlendMode.srcIn,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 18 * scaleFactor),

                  /// Task Title + Due Date
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 17 * scaleFactor,
                      fontWeight: FontWeight.bold,
                      color: const Color(0xFF0E1A34),
                    ),
                  ),
                  SizedBox(height: 12 * scaleFactor),

                  /// Due Date
                  _buildLabel("Due Date", scaleFactor),
                  Text(
                    dueDate,
                    style: TextStyle(
                      fontSize: 15 * scaleFactor,
                      fontWeight: FontWeight.w600,
                      color: const Color(0xFF0E1A34),
                    ),
                  ),

                  /// Divider
                  Padding(
                    padding: EdgeInsets.symmetric(vertical: 18 * scaleFactor),
                    child: Divider(
                      color: const Color(0xFFD5D5D5),
                      thickness: .5 * scaleFactor,
                    ),
                  ),

                  /// Description
                  _buildLabel("Description", scaleFactor),
                  Text(
                    description,
                    style: TextStyle(
                      fontSize: 13 * scaleFactor,
                      color: const Color(0xFF939393),
                      height: 1.6,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: 20 * scaleFactor),

            /// Doctor Instructions
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(22 * scaleFactor),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14 * scaleFactor),
                border: Border(
                  left: BorderSide(
                    color: const Color(0xFFFBBC05),
                    width: 3 * scaleFactor,
                  ),
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.04),
                    blurRadius: 10 * scaleFactor,
                    offset: Offset(0, 4 * scaleFactor),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  /// Doctor Instructions
                  Text(
                    "Doctor Instructions",
                    style: TextStyle(
                      fontSize: 15 * scaleFactor,
                      fontWeight: FontWeight.w600,
                      color: const Color(0xFF0E1A34),
                    ),
                  ),

                  SizedBox(height: 10 * scaleFactor),

                  /// Instruction Text
                  Text(
                    "\"Please complete this before our next appointment.\"",
                    style: TextStyle(
                      fontSize: 13 * scaleFactor,
                      fontWeight: FontWeight.w500,
                      color: const Color(0xFF939393),
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 120 * scaleFactor),
          ],
        ),
      ),
      bottomNavigationBar: Container(
        color: const Color(0xFFF8FAff),
        padding: EdgeInsets.fromLTRB(
          24 * scaleFactor,
          10 * scaleFactor,
          24 * scaleFactor,
          (isTablet ? 30 : 40) * scaleFactor,
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  _buildButton("Mark as Done", true,Color(0xFF2563EB), scaleFactor),
                  SizedBox(height: 12 * scaleFactor),
                  _buildButton(
                    "Back to Tasks",
                    false,
                    Color(0xFF3E3E3E),
                    scaleFactor,
                    onTap: () => Navigator.pop(context),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Doctor Ordered
  Widget _buildBadge(String text, double scale) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: 10 * scale,
        vertical: 6 * scale,
      ),
      decoration: BoxDecoration(
        color: const Color(0xFF2A66FF),
        borderRadius: BorderRadius.circular(5 * scale),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: Colors.white,
          fontSize: 11 * scale,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }

  Widget _buildLabel(String text, double scale) {
    return Padding(
      padding: EdgeInsets.only(bottom: 5 * scale),
      child: Text(
        text,
        style: TextStyle(
          color: const Color(0xFF0E1A34),
          fontSize: 13 * scale,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

  Widget _buildButton(
    String text,
    bool isPrimary,
    Color color,
    double scale, {
    VoidCallback? onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        height: 52 * scale,
        decoration: BoxDecoration(
          gradient:
              isPrimary
                  ? const LinearGradient(
                    colors: [Color(0xFF2563EB), Color(0xFF3B82F6)],
                  )
                  : null,
          color: isPrimary ? null : Colors.white,
          borderRadius: BorderRadius.circular(42 * scale),
          border:
              isPrimary
                  ? null
                  : Border.all(
                    color: const Color(0xFFCDCDCD),
                    width: 1.2 * scale,
                  ),
          boxShadow: [
            BoxShadow(
              color: color.withOpacity(0.25),
              blurRadius: 10 * scale,
              offset: Offset(0, 4 * scale),
            ),
          ],

        ),
        alignment: Alignment.center,
        child: Text(
          text,
          style: TextStyle(
            fontSize: 16 * scale,
            fontWeight: FontWeight.bold,
            color: isPrimary ? Colors.white : const Color(0xFF0E1A34),
          ),
        ),
      ),
    );
  }
}
