import 'package:flutter/material.dart';
import 'auth/login_screen.dart';

class OnBoardingScreen extends StatefulWidget {
  const OnBoardingScreen({super.key});

  @override
  State<OnBoardingScreen> createState() => _OnBoardingScreenState();
}

class _OnBoardingScreenState extends State<OnBoardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  final List<Map<String, dynamic>> _onboardingData = [
    {
      "image": "assets/images/Gemini_Generated_Image_wdbpe7wdbpe7wdbp-removebg-preview.png",
      "title": "Keep Your Medical\nRecords in One Place",
      "body": "Your whole medical history, always with you.",
    },
    {
      "image": "assets/images/onbb2.png",
      "title": "Track Your Health\nDaily & Easily",
      "body": "Monitor your vitals and keep track of your progress.",
    },
    {
      "image": "assets/images/on3.png",
      "title": "Connect with\nDoctors Instantly",
      "body": "Get professional medical advice whenever you need it.",
    },
  ];

  void _goToHome() {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (_) => const LoginScreen()),
    );
  }

  void _nextPage() {
    if (_currentPage < _onboardingData.length - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeIn,
      );
    } else {
      _goToHome();
    }
  }

  @override
  Widget build(BuildContext context) {
    // 1. حساب الـ Scale Factor الموحد (بناءً على عرض 375 للموبايل)
    final double screenWidth = MediaQuery.of(context).size.width;
    final bool isTablet = screenWidth >= 600;
    final double scaleFactor = isTablet ? (screenWidth / 500) : (screenWidth / 375);

    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFF),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            // الحفاظ على شكل المحتوى في التابلت ليظل "ملموم" بحد أقصى 450
            constraints: BoxConstraints(maxWidth: isTablet ? 450 * scaleFactor : screenWidth),
            child: Column(
              children: [
                /// زر الـ Skip (بنفس الستايل والخط 18)
                Padding(
                  padding: EdgeInsets.symmetric(
                      horizontal: 20 * scaleFactor,
                      vertical: 10 * scaleFactor
                  ),
                  child: Align(
                    alignment: Alignment.topRight,
                    child: TextButton(
                      onPressed: _goToHome,
                      child: Text(
                        "Skip",
                        style: TextStyle(
                          color: const Color(0xFF397FF5),
                          fontSize: 18 * scaleFactor,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ),
                ),

                /// منطقة الـ PageView (الصور والنصوص)
                Expanded(
                  child: PageView.builder(
                    controller: _pageController,
                    onPageChanged: (value) => setState(() => _currentPage = value),
                    itemCount: _onboardingData.length,
                    itemBuilder: (context, index) {
                      final data = _onboardingData[index];
                      return Padding(
                        padding: EdgeInsets.symmetric(horizontal: 24 * scaleFactor),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            // منطقة الصورة (مرنة لتناسب الشاشة)
                            Expanded(
                              flex: 3,
                              child: Center(
                                child: Image.asset(
                                  data["image"] as String,
                                  width: 300 * scaleFactor, // الحفاظ على الحجم الأصلي 300
                                  height: 300 * scaleFactor,
                                  fit: BoxFit.contain,
                                  errorBuilder: (context, error, stackTrace) =>
                                      Icon(Icons.image_not_supported, size: 100 * scaleFactor),
                                ),
                              ),
                            ),

                            SizedBox(height: 32 * scaleFactor),

                            // منطقة النصوص
                            Expanded(
                              flex: 2,
                              child: Column(
                                children: [
                                  Text(
                                    data["title"] as String,
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      fontSize: 24 * scaleFactor,
                                      fontWeight: FontWeight.bold,
                                      color: const Color(0xFF111827),
                                      height: 1.3,
                                    ),
                                  ),
                                  SizedBox(height: 16 * scaleFactor),
                                  Text(
                                    data["body"] as String,
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      fontSize: 16 * scaleFactor,
                                      color: const Color(0xFF6B7280),
                                      height: 1.5,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),

                /// المنطقة السفلية (النقاط + الزر)
                Padding(
                  padding: EdgeInsets.fromLTRB(24 * scaleFactor, 0, 24 * scaleFactor, 50 * scaleFactor),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // النقاط (Dots Indicator) بنفس الأبعاد والأنيميشن
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: List.generate(
                          _onboardingData.length,
                              (index) => AnimatedContainer(
                            duration: const Duration(milliseconds: 300),
                            margin: EdgeInsets.only(right: 6 * scaleFactor),
                            height: 7 * scaleFactor,
                            width: _currentPage == index ? 20 * scaleFactor : 11 * scaleFactor,
                            decoration: BoxDecoration(
                              color: _currentPage == index
                                  ? const Color(0xFF357AF3)
                                  : const Color(0xFFB4B4B4),
                              borderRadius: BorderRadius.circular(10 * scaleFactor),
                            ),
                          ),
                        ),
                      ),

                      SizedBox(height: 32 * scaleFactor),

                      /// الزر الرئيسي (Next / Get Started) بنفس التدرج والظل
                      _buildMainButton(scaleFactor),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // ميثود الزر للحفاظ على نظافة الكود (نفس الديزاين المتدرج 100%)
  Widget _buildMainButton(double scale) {
    return Container(
      width: double.infinity,
      height: 56 * scale,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF2563EB), Color(0xFF3B82F6)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(42 * scale), // الحفاظ على الحواف الدائرية جداً
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF2563EB).withOpacity(0.2),
            blurRadius: 10 * scale,
            offset: Offset(0, 4 * scale),
          )
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: _nextPage,
          borderRadius: BorderRadius.circular(42 * scale),
          child: Center(
            child: Text(
              _currentPage == _onboardingData.length - 1 ? "Get Started" : "Next",
              style: TextStyle(
                fontSize: 20 * scale,
                fontWeight: FontWeight.w700,
                color: Colors.white,
              ),
            ),
          ),
        ),
      ),
    );
  }
}