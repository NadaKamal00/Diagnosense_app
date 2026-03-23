import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class CustomBottomBar extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTap;
  final double scaleFactor; // استلام النسبة الموحدة

  const CustomBottomBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
    required this.scaleFactor,
  });

  @override
  Widget build(BuildContext context) {
    const Color unselectedColor = Color(0xFF939393);
    const Color selectedColor = Color(0xFF387EF5);

    return Container(
      // تحديد ارتفاع ثابت ومتجاوب للبار
      height: 85 * scaleFactor,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(25 * scaleFactor),
          topRight: Radius.circular(25 * scaleFactor),
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF8B8B8B).withOpacity(0.12),
            blurRadius: 30 * scaleFactor,
            offset: Offset(0, -5 * scaleFactor),
          ),
        ],
      ),
      child: Theme(
        data: Theme.of(context).copyWith(
          splashColor: Colors.transparent,
          highlightColor: Colors.transparent,
        ),
        child: BottomNavigationBar(
          currentIndex: currentIndex,
          onTap: onTap,
          backgroundColor: Colors.transparent,
          elevation: 0,
          type: BottomNavigationBarType.fixed,
          selectedItemColor: selectedColor,
          unselectedItemColor: unselectedColor,
          selectedFontSize: 12 * scaleFactor,
          unselectedFontSize: 12 * scaleFactor,
          selectedLabelStyle: TextStyle(
            fontWeight: FontWeight.w700,
            fontSize: 12 * scaleFactor,
            height: 1.5,
          ),
          unselectedLabelStyle: TextStyle(
            fontSize: 12 * scaleFactor,
            height: 1.5,
          ),
          items: [
            _buildNavItem("Home", 'assets/Icons/home.svg', 0),
            _buildNavItem("Tasks", 'assets/Icons/tasks.svg', 1),
            _buildNavItem("Settings", 'assets/Icons/settings.svg', 2),
          ],
        ),
      ),
    );
  }

  BottomNavigationBarItem _buildNavItem(String label, String iconPath, int index) {
    const Color unselectedColor = Color(0xFF939393);
    const Color selectedColor = Color(0xFF387EF5);

    final bool isSelected = currentIndex == index;
    // حجم الأيقونة يتناسب مع الـ scaleFactor
    final double iconSize = (isSelected ? 24 : 22) * scaleFactor;

    return BottomNavigationBarItem(
      icon: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: EdgeInsets.only(bottom: 4 * scaleFactor),
        child: SvgPicture.asset(
          iconPath,
          width: iconSize,
          height: iconSize,
          colorFilter: ColorFilter.mode(
              isSelected ? selectedColor : unselectedColor,
              BlendMode.srcIn
          ),
        ),
      ),
      label: label,
    );
  }
}